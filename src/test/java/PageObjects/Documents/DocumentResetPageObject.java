package PageObjects.Documents;

import PageObjects.query;
import lombok.extern.slf4j.Slf4j;
import net.serenitybdd.core.pages.PageObject;

import java.util.List;
import java.util.Map;

@Slf4j
public class DocumentResetPageObject extends PageObject {

    query dbQuery;

    // =========================================================
    // PRIVATE HELPER — Fetches lei_org_type id for one participant
    // orgTypeKey: 1=PB, 2=EB, 3=Client
    // Called internally — NOT exposed to feature file
    // =========================================================
    private String getLeiOrgTypeId(String docTypeId, String leiId, int orgTypeKey) {
        String sql = String.format(
                "SELECT id::text FROM odc_org.lei_org_type " +
                        "WHERE doc_type_id::text = '%s' " +
                        "AND lei_id = '%s' " +
                        "AND org_type_key = %d " +
                        "LIMIT 1",
                docTypeId, leiId, orgTypeKey
        );
        List<Map<String, Object>> result = dbQuery.fetchData(sql);
        if (result != null && !result.isEmpty()) {
            return (String) result.get(0).get("id");
        }
        log.warn("lei_org_type ID not found for leiId={}, orgTypeKey={}", leiId, orgTypeKey);
        return null;
    }


    // =========================================================
    // DN — CHECK if document exists
    // =========================================================
    public boolean doesDNDocumentExist(String docTypeId,
                                       String pbLeiId,
                                       String ebLeiId,
                                       String clientLeiId) {

        String pbLotId     = getLeiOrgTypeId(docTypeId, pbLeiId, 1);
        String ebLotId     = getLeiOrgTypeId(docTypeId, ebLeiId, 2);
        String clientLotId = getLeiOrgTypeId(docTypeId, clientLeiId, 3);

        if (pbLotId == null || ebLotId == null || clientLotId == null) {
            log.warn("DN existence check failed — one or more IDs not resolved. PB={}, EB={}, Client={}",
                    pbLotId, ebLotId, clientLotId);
            return false;
        }

        String sql = String.format(
                "SELECT dp.document_id " +
                        "FROM odc_doc.document d " +
                        "INNER JOIN odc_doc.document_participants dp ON d.id::text = dp.document_id::text " +
                        "WHERE d.document_type_id::text = '%s' " +
                        "GROUP BY dp.document_id " +
                        "HAVING " +
                        "SUM(CASE WHEN dp.lei_org_type_doctype_id::text = '%s' AND dp.org_type_id = 1 AND dp.sequence = 1 THEN 1 ELSE 0 END) = 1 " +
                        "AND SUM(CASE WHEN dp.lei_org_type_doctype_id::text = '%s' AND dp.org_type_id = 2 AND dp.sequence = 1 THEN 1 ELSE 0 END) = 1 " +
                        "AND SUM(CASE WHEN dp.lei_org_type_doctype_id::text = '%s' AND dp.org_type_id = 3 AND dp.sequence = 1 THEN 1 ELSE 0 END) = 1 " +
                        "AND COUNT(*) = 3",
                docTypeId, pbLotId, ebLotId, clientLotId
        );

        List<Map<String, Object>> result = dbQuery.fetchData(sql);
        boolean exists = result != null && !result.isEmpty();
        log.info("DN document exists check result: {}", exists);
        return exists;
    }


    // =========================================================
    // DF — CHECK if document exists
    // =========================================================
    public boolean doesDFDocumentExist(String docTypeId,
                                       String pbLeiId,
                                       String ebLeiId) {

        String pbLotId = getLeiOrgTypeId(docTypeId, pbLeiId, 1);
        String ebLotId = getLeiOrgTypeId(docTypeId, ebLeiId, 2);

        if (pbLotId == null || ebLotId == null) {
            log.warn("DF existence check failed — PB={}, EB={}", pbLotId, ebLotId);
            return false;
        }

        String sql = String.format(
                "SELECT dp.document_id " +
                        "FROM odc_doc.document d " +
                        "INNER JOIN odc_doc.document_participants dp ON d.id::text = dp.document_id::text " +
                        "WHERE d.document_type_id::text = '%s' " +
                        "GROUP BY dp.document_id " +
                        "HAVING " +
                        "SUM(CASE WHEN dp.lei_org_type_doctype_id::text = '%s' AND dp.org_type_id = 1 AND dp.sequence = 1 THEN 1 ELSE 0 END) = 1 " +
                        "AND SUM(CASE WHEN dp.lei_org_type_doctype_id::text = '%s' AND dp.org_type_id = 2 AND dp.sequence = 1 THEN 1 ELSE 0 END) = 1 " +
                        "AND COUNT(*) = 2",
                docTypeId, pbLotId, ebLotId
        );

        List<Map<String, Object>> result = dbQuery.fetchData(sql);
        boolean exists = result != null && !result.isEmpty();
        log.info("DF document exists check result: {}", exists);
        return exists;
    }


    // =========================================================
    // 4WAY — CHECK if document exists
    // =========================================================
    public boolean does4WayDocumentExist(String docTypeId,
                                         String pb1LeiId,
                                         String pb2LeiId,
                                         String client1LeiId,
                                         String client2LeiId) {

        String pb1LotId     = getLeiOrgTypeId(docTypeId, pb1LeiId, 1);
        String pb2LotId     = getLeiOrgTypeId(docTypeId, pb2LeiId, 1);
        String client1LotId = getLeiOrgTypeId(docTypeId, client1LeiId, 3);
        String client2LotId = getLeiOrgTypeId(docTypeId, client2LeiId, 3);

        if (pb1LotId == null || pb2LotId == null ||
                client1LotId == null || client2LotId == null) {
            log.warn("4WAY existence check failed — PB1={}, PB2={}, C1={}, C2={}",
                    pb1LotId, pb2LotId, client1LotId, client2LotId);
            return false;
        }

        String sql = String.format(
                "SELECT dp.document_id " +
                        "FROM odc_doc.document d " +
                        "INNER JOIN odc_doc.document_participants dp ON d.id::text = dp.document_id::text " +
                        "WHERE d.document_type_id::text = '%s' " +
                        "GROUP BY dp.document_id " +
                        "HAVING " +
                        "SUM(CASE WHEN dp.lei_org_type_doctype_id::text = '%s' AND dp.org_type_id = 1 AND dp.sequence = 1 THEN 1 ELSE 0 END) = 1 " +
                        "AND SUM(CASE WHEN dp.lei_org_type_doctype_id::text = '%s' AND dp.org_type_id = 1 AND dp.sequence = 2 THEN 1 ELSE 0 END) = 1 " +
                        "AND SUM(CASE WHEN dp.lei_org_type_doctype_id::text = '%s' AND dp.org_type_id = 3 AND dp.sequence = 1 THEN 1 ELSE 0 END) = 1 " +
                        "AND SUM(CASE WHEN dp.lei_org_type_doctype_id::text = '%s' AND dp.org_type_id = 3 AND dp.sequence = 2 THEN 1 ELSE 0 END) = 1 " +
                        "AND COUNT(*) = 4",
                docTypeId, pb1LotId, pb2LotId, client1LotId, client2LotId
        );

        List<Map<String, Object>> result = dbQuery.fetchData(sql);
        boolean exists = result != null && !result.isEmpty();
        log.info("4WAY document exists check result: {}", exists);
        return exists;
    }


    // =========================================================
    // DN — RESET (check first, then delete or skip)
    // =========================================================
    public void resetDNDocument(String docTypeId,
                                String pbLeiId,
                                String ebLeiId,
                                String clientLeiId) {

        log.info("--- DN RESET START ---");
        log.info("Checking DN document existence for PB={}, EB={}, Client={}", pbLeiId, ebLeiId, clientLeiId);

        if (!doesDNDocumentExist(docTypeId, pbLeiId, ebLeiId, clientLeiId)) {
            log.info("DN document NOT found in DB — skipping deletion.");
            return;
        }

        log.info("DN document found — proceeding with data reset...");
        String call = String.format(
                "CALL odc_doc.cleanup_document(" +
                        "p_doc_type_id   => '%s', " +
                        "p_pb_lei_id     => '%s', " +
                        "p_eb_lei_id     => '%s', " +
                        "p_client_lei_id => '%s')",
                docTypeId, pbLeiId, ebLeiId, clientLeiId
        );
        dbQuery.executeStoredProcedure(call);
        log.info("DN document reset complete.");
        log.info("--- DN RESET END ---");
    }


    // =========================================================
    // DF — RESET (check first, then delete or skip)
    // Also auto-deletes all linked child DN documents
    // =========================================================
    public void resetDFDocument(String docTypeId,
                                String pbLeiId,
                                String ebLeiId) {

        log.info("--- DF RESET START ---");
        log.info("Checking DF document existence for PB={}, EB={}", pbLeiId, ebLeiId);

        if (!doesDFDocumentExist(docTypeId, pbLeiId, ebLeiId)) {
            log.info("DF document NOT found in DB — skipping deletion.");
            return;
        }

        log.info("DF document found — proceeding with data reset (child DNs will also be cleaned)...");
        String call = String.format(
                "CALL odc_doc.cleanup_document(" +
                        "p_doc_type_id => '%s', " +
                        "p_pb_lei_id   => '%s', " +
                        "p_eb_lei_id   => '%s')",
                docTypeId, pbLeiId, ebLeiId
        );
        dbQuery.executeStoredProcedure(call);
        log.info("DF document reset complete.");
        log.info("--- DF RESET END ---");
    }


    // =========================================================
    // 4WAY — RESET (check first, then delete or skip)
    // =========================================================
    public void reset4WayDocument(String docTypeId,
                                  String pb1LeiId,
                                  String pb2LeiId,
                                  String client1LeiId,
                                  String client2LeiId) {

        log.info("--- 4WAY RESET START ---");
        log.info("Checking 4WAY document existence for PB1={}, PB2={}, C1={}, C2={}",
                pb1LeiId, pb2LeiId, client1LeiId, client2LeiId);

        if (!does4WayDocumentExist(docTypeId, pb1LeiId, pb2LeiId, client1LeiId, client2LeiId)) {
            log.info("4WAY document NOT found in DB — skipping deletion.");
            return;
        }

        log.info("4WAY document found — proceeding with data reset...");
        String call = String.format(
                "CALL odc_doc.cleanup_document(" +
                        "p_doc_type_id    => '%s', " +
                        "p_pb_lei_id      => '%s', " +
                        "p_eb_lei_id      => NULL, " +
                        "p_client_lei_id  => '%s', " +
                        "p_pb2_lei_id     => '%s', " +
                        "p_client2_lei_id => '%s')",
                docTypeId, pb1LeiId, client1LeiId, pb2LeiId, client2LeiId
        );
        dbQuery.executeStoredProcedure(call);
        log.info("4WAY document reset complete.");
        log.info("--- 4WAY RESET END ---");
    }
}