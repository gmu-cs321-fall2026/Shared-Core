package edu.gmu.careerlaunch.sharedcore.common;

import java.util.List;
import java.util.UUID;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Repository;

@Repository
public class CommonsRepository
{
    @Autowired
    private JdbcTemplate jdbcTemplate;

    private final RowMapper<UserProfileSummary> userProfSumMapper = (rs, rowNum) -> {
        return new UserProfileSummary(
            rs.getString("email"),
            rs.getString("role"),
            rs.getString("full_name"),
            rs.getString("hash_start")
        );
    };

    private final RowMapper<AccountRoleCount> accountRoleCountMapper = (rs, rowNum) ->
        new AccountRoleCount(rs.getString("role"), rs.getLong("accounts"));

    private final RowMapper<NotificationInboxItem> notificationInboxMapper = (rs, rowNum) ->
        new NotificationInboxItem(
            rs.getString("type"),
            rs.getString("message"),
            rs.getString("unread"),
            rs.getString("created_at")
        );

    public List<String> getTables() {
        String sql = """
                SELECT tablename
                FROM pg_catalog.pg_tables
                WHERE schemaname = current_schema()
                ORDER BY tablename
                """;
        return jdbcTemplate.queryForList(sql, String.class);
    }

    public List<UserProfileSummary> findUsersWithProfiles() {
        String sql = """
                SELECT u.email, u.role, p.full_name,
                       LEFT(u.password_hash, 15) AS hash_start
                FROM users u
                JOIN profiles p ON p.user_id = u.id
                """;
        return jdbcTemplate.query(sql, userProfSumMapper);
    }

    public List<AccountRoleCount> countAccountsPerRole() {
        String sql = """
                SELECT u.role, count(*) AS accounts
                FROM users u
                GROUP BY u.role
                ORDER BY accounts DESC
                """;
        return jdbcTemplate.query(sql, accountRoleCountMapper);
    }

    public List<NotificationInboxItem> findNotificationInbox(UUID userId) {
        String sql = """
                SELECT type, message, CASE WHEN is_read THEN '' ELSE 'NEW' END AS unread,
                       created_at::text AS created_at
                FROM notifications
                WHERE user_id = ?
                ORDER BY created_at DESC
                """;
        return jdbcTemplate.query(sql, notificationInboxMapper, userId);
    }

    public record UserProfileSummary(String email, String role, String fullName, String hashStart) {
    }

    public record AccountRoleCount(String role, long accounts) {
    }

    public record NotificationInboxItem(String type, String message, String unread, String createdAt) {
    }
}