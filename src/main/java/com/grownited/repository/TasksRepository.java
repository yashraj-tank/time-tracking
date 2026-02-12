package com.grownited.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.grownited.entity.TasksEntity;

@Repository
public interface TasksRepository extends JpaRepository<TasksEntity, Integer>{

}
