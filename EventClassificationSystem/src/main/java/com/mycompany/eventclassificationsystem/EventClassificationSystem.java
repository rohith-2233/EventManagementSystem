package com.mycompany.eventclassificationsystem;

import weka.classifiers.Classifier;
import weka.classifiers.Evaluation;
import weka.classifiers.trees.J48;
import weka.core.Instances;
import weka.core.Instance;
import weka.core.converters.ConverterUtils.DataSource;
import java.util.Random;

public class EventClassificationSystem {
    public static void main(String[] args) throws Exception {

        // Load dataset
        DataSource source = new DataSource("src/main/resources/synthetic_event_data.csv");
        Instances data = source.getDataSet();

        // Set class attribute
        data.setClassIndex(0); // Assuming the class is the first column

        // Shuffle the data
        data.randomize(new Random(1));

        // Split dataset: 70% training, 30% testing
        int trainSize = (int) Math.round(data.numInstances() * 0.7);
        int testSize = data.numInstances() - trainSize;

        Instances trainData = new Instances(data, 0, trainSize);
        Instances testData = new Instances(data, trainSize, testSize);

        // Build the classifier
        Classifier cls = new J48(); // Decision Tree
        cls.buildClassifier(trainData);

        // Evaluate the classifier
        Evaluation eval = new Evaluation(trainData);
        eval.evaluateModel(cls, testData);

        // Print predictions
        for (int i = 0; i < testData.numInstances(); i++) {
            Instance inst = testData.instance(i);
            double pred = cls.classifyInstance(inst);
            System.out.println("Actual: " + testData.classAttribute().value((int) inst.classValue())
                    + ", Predicted: " + testData.classAttribute().value((int) pred));
        }

        // Print evaluation results
        System.out.println(eval.toSummaryString("\n=== Evaluation Summary ===\n", false));
        System.out.println(eval.toMatrixString("\n=== Confusion Matrix ===\n"));
        System.out.println(eval.toClassDetailsString("\n=== Detailed Accuracy By Class ===\n"));
    }
}
