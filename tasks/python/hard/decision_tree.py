import numpy as np

# TODO: Implement the Decision Tree Classifier using NumPy

class DecisionTreeClassifier:
    def __init__(self, max_depth=None):
        self.max_depth = max_depth
        self.tree = None

    def fit(self, X, y):
        self.tree = self._build_tree(X, y, depth=0)

    def _build_tree(self, X, y, depth):
        if self.max_depth is not None and depth >= self.max_depth:
            return self._leaf_value(y)
        
        if len(np.unique(y)) == 1:
            return self._leaf_value(y)
        
        best_feature, best_threshold = self._best_split(X, y)
        
        if best_feature is None:
            return self._leaf_value(y)
        
        left_idx = X[:, best_feature] < best_threshold
        right_idx = ~left_idx
        
        if np.sum(left_idx) == 0 or np.sum(right_idx) == 0:
            return self._leaf_value(y)
        
        left_subtree = self._build_tree(X[left_idx], y[left_idx], depth + 1)
        right_subtree = self._build_tree(X[right_idx], y[right_idx], depth + 1)
        
        return {
            'feature': best_feature,
            'threshold': best_threshold,
            'left': left_subtree,
            'right': right_subtree
        }

    def _best_split(self, X, y):
        best_gain = -1
        best_feature = None
        best_threshold = None
        
        for feature in range(X.shape[1]):
            thresholds = np.unique(X[:, feature])
            for threshold in thresholds:
                gain = self._information_gain(X, y, feature, threshold)
                if gain > best_gain:
                    best_gain = gain
                    best_feature = feature
                    best_threshold = threshold
        
        return best_feature, best_threshold

    def _information_gain(self, X, y, feature, threshold):
        parent_entropy = self._entropy(y)
        
        left_idx = X[:, feature] < threshold
        right_idx = ~left_idx
        
        if np.sum(left_idx) == 0 or np.sum(right_idx) == 0:
            return 0
        
        n = len(y)
        n_left = np.sum(left_idx)
        n_right = np.sum(right_idx)
        
        child_entropy = (n_left / n) * self._entropy(y[left_idx]) + (n_right / n) * self._entropy(y[right_idx])
        
        return parent_entropy - child_entropy

    def _entropy(self, y):
        if len(y) == 0:
            return 0
        _, counts = np.unique(y, return_counts=True)
        probabilities = counts / len(y)
        return -np.sum(probabilities * np.log2(probabilities + 1e-10))

    def _leaf_value(self, y):
        values, counts = np.unique(y, return_counts=True)
        return values[np.argmax(counts)]

    def predict(self, X):
        return np.array([self._predict_one(x, self.tree) for x in X])

    def _predict_one(self, x, tree):
        if not isinstance(tree, dict):
            return tree
        
        if x[tree['feature']] < tree['threshold']:
            return self._predict_one(x, tree['left'])
        else:
            return self._predict_one(x, tree['right'])

# Example usage
if __name__ == "__main__":
    # Simple test dataset
    X = np.array([[1, 2], [2, 3], [3, 1], [4, 2], [5, 3]])
    y = np.array([0, 0, 1, 1, 1])
    
    clf = DecisionTreeClassifier(max_depth=3)
    clf.fit(X, y)
    predictions = clf.predict(X)
    print("Predictions:", predictions)
    print("Actual:", y)