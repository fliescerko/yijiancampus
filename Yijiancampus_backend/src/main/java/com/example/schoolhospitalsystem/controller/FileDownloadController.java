package com.example.schoolhospitalsystem.controller;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.core.io.FileSystemResource;
import org.springframework.core.io.Resource;
import org.springframework.http.HttpHeaders;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.io.File;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;

/**
 * 文件下载控制器
 * 提供 APK 等文件的下载服务
 */
@RestController
@RequestMapping("/api/downloads")
public class FileDownloadController {
    
    private static final Logger log = LoggerFactory.getLogger(FileDownloadController.class);
    
    // APK 文件存储路径（可根据实际情况修改）
    private static final String APK_STORAGE_PATH = "D:/Yijiancampus/apk/";
    
    /**
     * 下载 APK 文件
     * @param version 版本号，如：latest, v1.0.0 等
     */
    @GetMapping("/apk/{version}")
    public ResponseEntity<Resource> downloadApk(@PathVariable String version) {
        try {
            String fileName;
            
            if ("latest".equals(version)) {
                // 下载最新版本
                fileName = "app-release.apk";
            } else {
                fileName = "app-" + version + ".apk";
            }
            
            Path filePath = Paths.get(APK_STORAGE_PATH + fileName);
            File file = filePath.toFile();
            
            if (!file.exists()) {
                log.error("APK 文件不存在：{}", filePath);
                return ResponseEntity.notFound().build();
            }
            
            Resource resource = new FileSystemResource(file);
            
            // 获取文件大小
            long fileSize = file.length();
            log.info("准备下载 APK 文件：{}, 大小：{} bytes", fileName, fileSize);
            
            return ResponseEntity.ok()
                    .header(HttpHeaders.CONTENT_DISPOSITION, 
                            "attachment; filename=\"" + file.getName() + "\"")
                    .header(HttpHeaders.CONTENT_LENGTH, String.valueOf(fileSize))
                    .contentType(MediaType.parseMediaType("application/vnd.android.package-archive"))
                    .body(resource);
                    
        } catch (Exception e) {
            log.error("下载 APK 失败", e);
            return ResponseEntity.internalServerError().build();
        }
    }
    
    /**
     * 获取 APK 下载链接（用于生成二维码）
     * @param version 版本号
     * @return 完整的下载 URL
     */
    @GetMapping("/apk-url/{version}")
    public ResponseEntity<String> getApkDownloadUrl(@PathVariable String version) {
        // 这里返回的是纯文本 URL，方便生成二维码
        String baseUrl = getBaseUrl();
        String downloadUrl = baseUrl + "/api/downloads/apk/" + version;
        
        log.info("生成 APK 下载链接：{}", downloadUrl);
        
        return ResponseEntity.ok()
                .contentType(MediaType.TEXT_PLAIN)
                .body(downloadUrl);
    }
    
    /**
     * 获取服务器基础 URL
     */
    private String getBaseUrl() {
        // 如果是生产环境，使用公网 IP
        // 如果是开发环境，使用 localhost
        return "http://47.94.21.25:8080";
    }
}
