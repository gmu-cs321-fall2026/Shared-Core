package edu.gmu.careerlaunch.sharedcore.auth;
import org.springframework.data.jpa.repository.JpaRepository;


//Handles database operations
public interface UserRepository extends JpaRepository<UserCore, Long>
{
    UserCore findByEmail(String email);
    boolean existsByEmail(String email);
}