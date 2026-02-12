package com.grownited.repository;

import org.springframework.data.jpa.repository.JpaRepository;

import org.springframework.stereotype.Repository;

import com.grownited.entity.DevloperEntity;

@Repository
public interface DevloperRepository extends JpaRepository<DevloperEntity, Integer> {

}
