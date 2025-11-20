resource "aws_iam_policy" "lamba_policy" {
  depends_on  = [aws_iam_role.lambda_role]
  name        = var.iam_lambda_policy
  description = "My test policy"

  policy = jsonencode({
    Version = "2012-10-17",
    Statement = [
      {
        Sid    = "Statement1",
        Effect = "Allow",
        Action = [
          "logs:CreateLogGroup",
          "logs:CreateLogStream",
          "logs:PutLogEvents"
        ],
        Resource = "*"
      },
      {
        Sid    = "Statement2",
        Effect = "Allow",
        Action = [
          "ecr:BatchCheckLayerAvailability",
          "ecr:BatchDeleteImage",
          "ecr:BatchGetImage",
          "ecr:BatchGetRepositoryScanningConfiguration",
          "ecr:BatchImportUpstreamImage",
          "ecr:CompleteLayerUpload",
          "ecr:DescribeImageReplicationStatus",
          "ecr:DescribeImageScanFindings",
          "ecr:DescribeImages",
          "ecr:DescribePullThroughCacheRules",
          "ecr:DescribeRegistry",
          "ecr:DescribeRepositories",
          "ecr:DescribeRepositoryCreationTemplates",
          "ecr:GetAccountSetting",
          "ecr:GetAuthorizationToken",
          "ecr:GetDownloadUrlForLayer",
          "ecr:GetImageCopyStatus",
          "ecr:GetLifecyclePolicy",
          "ecr:GetLifecyclePolicyPreview",
          "ecr:GetRegistryPolicy",
          "ecr:GetRegistryScanningConfiguration",
          "ecr:GetRepositoryPolicy",
          "ecr:ListImages",
          "ecr:ListTagsForResource",
          "ecr:StartImageScan",
          "ecr:TagResource"
        ],
        Resource = "*"
      },
      {
        Sid    = "Statement3",
        Effect = "Allow",
        Action = [
          "xray:BatchGetTraceSummaryById",
          "xray:BatchGetTraces",
          "xray:CreateGroup",
          "xray:CreateSamplingRule",
          "xray:GetDistinctTraceGraphs",
          "xray:GetEncryptionConfig",
          "xray:GetGroup",
          "xray:GetGroups",
          "xray:GetIndexingRules",
          "xray:GetInsight",
          "xray:GetInsightEvents",
          "xray:GetInsightImpactGraph",
          "xray:GetInsightSummaries",
          "xray:GetRetrievedTracesGraph",
          "xray:GetSamplingRules",
          "xray:GetSamplingStatisticSummaries",
          "xray:GetSamplingTargets",
          "xray:GetServiceGraph",
          "xray:GetTimeSeriesServiceStatistics",
          "xray:GetTraceGraph",
          "xray:GetTraceSegmentDestination",
          "xray:GetTraceSummaries",
          "xray:Link",
          "xray:ListResourcePolicies",
          "xray:ListRetrievedTraces",
          "xray:ListTagsForResource",
          "xray:TagResource",
          "xray:UpdateGroup",
          "xray:UpdateIndexingRule",
          "xray:PutTelemetryRecords",
          "xray:PutTraceSegments",
          "xray:StartTraceRetrieval",
          "xray:PutSpansForIndexing",
          "xray:PutSpans"
        ],
        Resource = "*"
      }
    ]
  })
}



