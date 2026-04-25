package com.example.moovie

import org.springframework.boot.autoconfigure.SpringBootApplication
import org.springframework.boot.runApplication

@SpringBootApplication
class MoovieApplication

fun main(args: Array<String>) {
    runApplication<MoovieApplication>(*args)
}
