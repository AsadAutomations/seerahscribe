# Architecture Overview (sketch)

Ingest MP3 → S3 → EventBridge → Step Functions (Distributed Map) → ECS tasks (GPU+CPU).  
Chunk → Whisper → Clean → Summarize → Publish artefacts.

See ADRs for naming and IAM strategy.
