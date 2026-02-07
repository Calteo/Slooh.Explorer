-- Slooh.Explorer.Enhanced - Download Tracking Database
-- SQLite Database Schema v1.0
-- Location: %LOCALAPPDATA%\Slooh.Explorer\downloads.db

-- ============================================================================
-- Database Version Tracking
-- ============================================================================
CREATE TABLE IF NOT EXISTS schema_version (
    version INTEGER PRIMARY KEY,
    applied_date TEXT NOT NULL,
    description TEXT
);

INSERT INTO schema_version (version, applied_date, description) 
VALUES (1, datetime('now'), 'Initial schema - download tracking');

-- ============================================================================
-- Downloads Table - Tracks all downloaded images
-- ============================================================================
CREATE TABLE IF NOT EXISTS downloads (
    -- Primary identification
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    image_id INTEGER NOT NULL,           -- Slooh image ID
    customer_image_id INTEGER,           -- Customer-specific image ID
    mission_id INTEGER NOT NULL,         -- Slooh mission ID
    
    -- Image metadata
    title TEXT NOT NULL,                 -- Image title
    filename TEXT NOT NULL,              -- Original filename from Slooh
    download_url TEXT NOT NULL,          -- Source URL
    
    -- Local file information
    local_path TEXT NOT NULL,            -- Full path where file was saved
    file_size INTEGER,                   -- File size in bytes
    file_hash TEXT,                      -- SHA256 hash for verification
    
    -- Capture information
    telescope TEXT,                      -- Telescope name (e.g., "Chile One")
    instrument TEXT,                     -- Instrument/camera name
    capture_date TEXT,                   -- When image was captured (ISO 8601)
    
    -- Download tracking
    download_date TEXT NOT NULL,         -- When downloaded (ISO 8601)
    download_success INTEGER DEFAULT 1,  -- 1 = success, 0 = failed
    
    -- Deletion tracking (for Issue #3)
    deleted INTEGER DEFAULT 0,           -- 0 = exists, 1 = deleted
    deleted_date TEXT,                   -- When file was deleted
    deletion_reason TEXT,                -- Why deleted (user/manual/cleanup)
    
    -- Constraints
    UNIQUE(image_id, mission_id)        -- Prevent duplicate tracking
);

-- Indexes for fast lookups
CREATE INDEX IF NOT EXISTS idx_image_id ON downloads(image_id);
CREATE INDEX IF NOT EXISTS idx_mission_id ON downloads(mission_id);
CREATE INDEX IF NOT EXISTS idx_download_date ON downloads(download_date);
CREATE INDEX IF NOT EXISTS idx_deleted ON downloads(deleted);
CREATE INDEX IF NOT EXISTS idx_local_path ON downloads(local_path);

-- ============================================================================
-- Download Statistics View (for reporting)
-- ============================================================================
CREATE VIEW IF NOT EXISTS download_stats AS
SELECT 
    COUNT(*) as total_downloads,
    COUNT(CASE WHEN deleted = 0 THEN 1 END) as active_files,
    COUNT(CASE WHEN deleted = 1 THEN 1 END) as deleted_files,
    SUM(file_size) as total_size_bytes,
    MIN(download_date) as first_download,
    MAX(download_date) as last_download
FROM downloads;

-- ============================================================================
-- Mission Statistics View
-- ============================================================================
CREATE VIEW IF NOT EXISTS mission_stats AS
SELECT 
    mission_id,
    COUNT(*) as total_images,
    COUNT(CASE WHEN deleted = 0 THEN 1 END) as active_images,
    SUM(file_size) as total_size,
    MIN(download_date) as first_download,
    MAX(download_date) as last_download
FROM downloads
GROUP BY mission_id;