@DataReset @Regression
Feature: Document Data Reset - Delete documents from DB for test cleanup

# ==========================================================================
     # DN Document Reset
       # Pass: docTypeId, PB lei_id, EB lei_id, Client lei_id
       # orgTypeKey is hardcoded inside PageObject (PB=1, EB=2, Client=3)
       # orgTypeKey is auto-resolved: PB=1, EB=2, Client=3
      # Checks if doc exists first → deletes if yes → skips if no
#============================================================================

    @Reset-DN
    Scenario: Reset DN document for PB OSTTRA + EB CITIGROUP + Client AirBerlin
      Given User resets DN document
        | docTypeId   | 2bf00cd5-9056-41a1-a44d-5eb7a555010d |
        | pbLeiId     | 5299009IW4MUXDSW3Q73                 |
        | ebLeiId     | 6SHGI4ZSSLCXXQSBB395                 |
        | clientLeiId | 529900AJLXERVU6GEY09                 |


  # ============================================================
  # DF Reset
  # Checks if doc exists first → deletes if yes (+ child DNs) → skips if no
  # orgTypeKey auto-resolved: PB=1, EB=2
  # ============================================================
    @Reset-DF
    Scenario: Reset DF document for PB OSTTRA + EB CITIGROUP
      Given User resets DF document
        | docTypeId | 7e8116e9-0bb6-4317-bc1b-f980b97bd794 |
        | pbLeiId   | 5299009IW4MUXDSW3Q73                 |
        | ebLeiId   | 6SHGI4ZSSLCXXQSBB395                 |


  # ============================================================
  # 4Way Reset
  # Checks if doc exists first → deletes if yes → skips if no
  # orgTypeKey auto-resolved:
  #   pb1LeiId     → org_type=1, sequence=1
  #   pb2LeiId     → org_type=1, sequence=2
  #   client2LeiId → org_type=3, sequence=2
  #   client1LeiId → org_type=3, sequence=1
  # ============================================================
    @Reset-4Way
    Scenario: Reset 4Way document
      Given User resets 4Way document
        | docTypeId     | 4dcb345e-4611-4a3c-931f-b5325c3df722 |
        | pb1LeiId      | 549300R8VQU8TQTZVP73                |
        | pb2LeiId      | 529900AL4GVSQPHIR871                |
        | client2LeiId  | 5299009VW0ENXCLPYP39                |
        | client1LeiId  | 81560080A43797CCF843                |