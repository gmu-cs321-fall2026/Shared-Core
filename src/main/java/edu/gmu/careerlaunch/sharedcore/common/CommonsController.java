package edu.gmu.careerlaunch.sharedcore.common;

import java.util.List;
import java.util.Map;

import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.bind.annotation.RestController;

@RestController
public class CommonsController 
{
    private final CommonsRepository commonsRepository;

    public CommonsController(CommonsRepository commonsRepository) 
    {
        this.commonsRepository = commonsRepository;
    }

    @GetMapping("/demo/1-1")
    @ResponseBody
    public List<String> getTables() 
    {
        return commonsRepository.getTables();
    }
}
