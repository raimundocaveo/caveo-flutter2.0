enum OpeningStep {
  userDocumentsCollecting('user-documents-collecting'),
  companyDocumentsCollecting('company-documents-collecting'),
  digitalCertificateNaturalPerson('digital-certificate-natural-person'),
  digitalCertificateNaturalIssued('digital-certificate-natural-issued');

  final String value;
  const OpeningStep(this.value);
}

enum OpeningQuestion {
  personalIdentification('personal-identification'),
  faceRecognition('face-recognition'),
  personalInfo('personal-info'),
  enterpriseInfo('enterprise-info');

  final String value;
  const OpeningQuestion(this.value);
}
