@id("95fc60fa-82f4-4de9-9a62-1adc5cbce705")
@nodeType("SQL:::SQLFact")
SELECT
    TO_DATE("PICKUP_DATETIME")                    AS "PICKUP_DATE"          @id("eab578") @isBusinessKey,
    "PU_LOCATION_ID"                     AS "PU_LOCATION_ID"           @id("a97a5f") @isBusinessKey,
    SUM("TRIP_DISTANCE")                      AS "TRIP_DISTANCE"            @id("d2872f"),
    SUM("TIP_AMOUNT")                         AS "TIP_AMOUNT"               @id("964e3e"),
    SUM("TIP_AMOUNT2")                        AS "TIP_AMOUNT2"              @id("52bacf"),
     CAST(CURRENT_TIMESTAMP AS TIMESTAMP) AS "SYSTEM_CREATE_DATE"       @id("cc7b82") @isSystemCreateDate,
    CAST(CURRENT_TIMESTAMP AS TIMESTAMP) AS "SYSTEM_UPDATE_DATE"       @id("be392b") @isSystemUpdateDate
FROM {{ ref('SILVER', 'FCT_YELLOW_CAB_TRIPS1') }} "FCT_YELLOW_CAB_TRIPS1"
GROUP BY ALL