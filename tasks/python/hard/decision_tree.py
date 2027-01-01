"""Decision Tree Classifier implemented from scratch using NumPy."""

import numpy as np


def gini_impurity(y):
    """Return the Gini impurity of a set of class labels."""
    if len(y) == 0:
        return 0.0
    _, counts = np.unique(y, return_counts=True)
    probabilities = counts / len(y)
    return 1.0 - np.sum(probabilities ** 2)


class Node:
    def __init__(self, predicted_class, feature=None, threshold=None,
                 left=None, right=None):
        self.predicted_class = predicted_class
        self.feature = feature
        self.threshold = threshold
        self.left = left
        self.right = right


class DecisionTree:
    """A simple decision tree classifier using Gini impurity."""

    def __init__(self, max_depth=5, min_samples_split=2):
        self.max_depth = max_depth
        self.min_samples_split = min_samples_split
        self.root = None

    def fit(self, X, y):
        X = np.asarray(X, dtype=float)
        y = np.asarray(y)
        self.root = self._build(X, y, depth=0)
        return self

    def _build(self, X, y, depth):
        predicted_class = np.bincount(y).argmax()
        node = Node(predicted_class)

        if (depth >= self.max_depth or len(y) < self.min_samples_split
                or len(np.unique(y)) == 1):
            return node

        best_gain = 0.0
        best_split = None
        parent_impurity = gini_impurity(y)

        for feature in range(X.shape[1]):
            thresholds = np.unique(X[:, feature])
            for threshold in thresholds:
                left_mask = X[:, feature] <= threshold
                right_mask = ~left_mask
                if left_mask.sum() == 0 or right_mask.sum() == 0:
                    continue
                weighted = (
                    left_mask.sum() * gini_impurity(y[left_mask])
                    + right_mask.sum() * gini_impurity(y[right_mask])
                ) / len(y)
                gain = parent_impurity - weighted
                if gain > best_gain:
                    best_gain = gain
                    best_split = (feature, threshold, left_mask)

        if best_split is None:
            return node

        feature, threshold, left_mask = best_split
        node.feature = feature
        node.threshold = threshold
        node.left = self._build(X[left_mask], y[left_mask], depth + 1)
        node.right = self._build(X[~left_mask], y[~left_mask], depth + 1)
        return node

    def predict_one(self, sample, node=None):
        node = node or self.root
        if node.feature is None:
            return node.predicted_class
        if sample[node.feature] <= node.threshold:
            return self.predict_one(sample, node.left)
        return self.predict_one(sample, node.right)

    def predict(self, X):
        return np.array([self.predict_one(sample) for sample in X])

    def print_tree(self, node=None, indent=""):
        node = node or self.root
        if node.feature is None:
            print(f"{indent}Predict class {node.predicted_class}")
            return
        print(f"{indent}Feature {node.feature} <= {node.threshold:.2f}?")
        print(f"{indent}Yes:")
        self.print_tree(node.left, indent + "  ")
        print(f"{indent}No:")
        self.print_tree(node.right, indent + "  ")


def main():
    # Small dataset with 3 features and 2 classes.
    X = np.array([
        [0.1, 0.2, 0.3], [0.2, 0.1, 0.4], [0.3, 0.3, 0.2],
        [0.4, 0.2, 0.5], [0.2, 0.4, 0.3], [0.3, 0.2, 0.1],
        [0.8, 0.9, 0.7], [0.9, 0.8, 0.6], [0.7, 0.9, 0.8],
        [0.9, 0.7, 0.9], [0.8, 0.8, 0.9], [0.7, 0.7, 0.6],
    ])
    y = np.array([0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1])

    # Simple train/test split: every third sample is a test sample.
    test_mask = np.arange(len(y)) % 3 == 2
    X_train, y_train = X[~test_mask], y[~test_mask]
    X_test, y_test = X[test_mask], y[test_mask]

    tree = DecisionTree(max_depth=3)
    tree.fit(X_train, y_train)

    print("Decision tree:")
    tree.print_tree()

    predictions = tree.predict(X_test)
    accuracy = np.mean(predictions == y_test)
    true_positive = np.sum((predictions == 1) & (y_test == 1))
    false_positive = np.sum((predictions == 1) & (y_test == 0))
    false_negative = np.sum((predictions == 0) & (y_test == 1))
    precision = true_positive / (true_positive + false_positive) \
        if true_positive + false_positive else 0.0
    recall = true_positive / (true_positive + false_negative) \
        if true_positive + false_negative else 0.0

    print(f"Accuracy: {accuracy:.2f}")
    print(f"Precision: {precision:.2f}")
    print(f"Recall: {recall:.2f}")

    sample = [0.4, 0.6, 0.5]
    print(f"The predicted class for the sample {sample} is "
          f"{tree.predict_one(sample)}.")


if __name__ == "__main__":
    main()
