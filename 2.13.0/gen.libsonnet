{
  // Backstage parameters
  backstage: {
    // Affinity for pod assignment: Ref: https://kubernetes.io/docs/concepts/configuration/assign-pod-node/#affinity-and-anti-affinity
    affinity: {
      // Node affinity is a group of node affinity scheduling rules.
      nodeAffinity: {
        // Transforms each element using the function f.
        mapPreferredDuringSchedulingIgnoredDuringExecution(f): { backstage+: { affinity+: { nodeAffinity+: { preferredDuringSchedulingIgnoredDuringExecution: std.map(f, super.preferredDuringSchedulingIgnoredDuringExecution) } } } },
        // Helpers to construct a single item of `preferredDuringSchedulingIgnoredDuringExecution`.
        //
        // The scheduler will prefer to schedule pods to nodes that satisfy the affinity expressions specified by this field, but it may choose a node that violates one or more of the expressions. The node that is most preferred is the one with the greatest sum of weights, i.e. for each node that meets all of the scheduling requirements (resource request, requiredDuringScheduling affinity expressions, etc.), compute a sum by iterating through the elements of this field and adding "weight" to the sum if the node matches the corresponding matchExpressions; the node(s) with the highest sum are the most preferred.
        preferredDuringSchedulingIgnoredDuringExecution: {
          // A null or empty node selector term matches no objects. The requirements of them are ANDed. The TopologySelectorTerm type implements a subset of the NodeSelectorTerm.
          preference: {
            // Transforms each element using the function f.
            mapMatchExpressions(f): { preference+: { matchExpressions: std.map(f, super.matchExpressions) } },
            // Transforms each element using the function f.
            mapMatchFields(f): { preference+: { matchFields: std.map(f, super.matchFields) } },
            // Helpers to construct a single item of `matchExpressions`.
            //
            // A list of node selector requirements by node's labels.
            matchExpressions: {
              // Transforms each element using the function f.
              mapValues(f): { values: std.map(f, super.values) },
              // The label key that the selector applies to.
              withKey(key): { key: key },
              // Represents a key's relationship to a set of values. Valid operators are In, NotIn, Exists, DoesNotExist. Gt, and Lt.
              withOperator(operator): { operator: operator },
              // An array of string values. If the operator is In or NotIn, the values array must be non-empty. If the operator is Exists or DoesNotExist, the values array must be empty. If the operator is Gt or Lt, the values array must have a single element, which will be interpreted as an integer. This array is replaced during a strategic merge patch.
              withValues(values): { values: if std.isArray(v=values) then values else [values] },
              // An array of string values. If the operator is In or NotIn, the values array must be non-empty. If the operator is Exists or DoesNotExist, the values array must be empty. If the operator is Gt or Lt, the values array must have a single element, which will be interpreted as an integer. This array is replaced during a strategic merge patch.
              //
              // **Note:** This function appends passed data to existing values
              withValuesMixin(values): { values+: if std.isArray(v=values) then values else [values] },
            },
            // Helpers to construct a single item of `matchFields`.
            //
            // A list of node selector requirements by node's fields.
            matchFields: {
              // Transforms each element using the function f.
              mapValues(f): { values: std.map(f, super.values) },
              // The label key that the selector applies to.
              withKey(key): { key: key },
              // Represents a key's relationship to a set of values. Valid operators are In, NotIn, Exists, DoesNotExist. Gt, and Lt.
              withOperator(operator): { operator: operator },
              // An array of string values. If the operator is In or NotIn, the values array must be non-empty. If the operator is Exists or DoesNotExist, the values array must be empty. If the operator is Gt or Lt, the values array must have a single element, which will be interpreted as an integer. This array is replaced during a strategic merge patch.
              withValues(values): { values: if std.isArray(v=values) then values else [values] },
              // An array of string values. If the operator is In or NotIn, the values array must be non-empty. If the operator is Exists or DoesNotExist, the values array must be empty. If the operator is Gt or Lt, the values array must have a single element, which will be interpreted as an integer. This array is replaced during a strategic merge patch.
              //
              // **Note:** This function appends passed data to existing values
              withValuesMixin(values): { values+: if std.isArray(v=values) then values else [values] },
            },
            // A list of node selector requirements by node's labels.
            withMatchExpressions(matchExpressions): { preference+: { matchExpressions: if std.isArray(v=matchExpressions) then matchExpressions else [matchExpressions] } },
            // A list of node selector requirements by node's labels.
            //
            // **Note:** This function appends passed data to existing values
            withMatchExpressionsMixin(matchExpressions): { preference+: { matchExpressions+: if std.isArray(v=matchExpressions) then matchExpressions else [matchExpressions] } },
            // A list of node selector requirements by node's fields.
            withMatchFields(matchFields): { preference+: { matchFields: if std.isArray(v=matchFields) then matchFields else [matchFields] } },
            // A list of node selector requirements by node's fields.
            //
            // **Note:** This function appends passed data to existing values
            withMatchFieldsMixin(matchFields): { preference+: { matchFields+: if std.isArray(v=matchFields) then matchFields else [matchFields] } },
          },
          // A null or empty node selector term matches no objects. The requirements of them are ANDed. The TopologySelectorTerm type implements a subset of the NodeSelectorTerm.
          withPreference(preference): { preference: preference },
          // A null or empty node selector term matches no objects. The requirements of them are ANDed. The TopologySelectorTerm type implements a subset of the NodeSelectorTerm.
          //
          // **Note:** This function merges passed data with existing values
          withPreferenceMixin(preference): { preference+: preference },
          // Weight associated with matching the corresponding nodeSelectorTerm, in the range 1-100.
          withWeight(weight): { weight: weight },
        },
        // A node selector represents the union of the results of one or more label queries over a set of nodes; that is, it represents the OR of the selectors represented by the node selector terms.
        requiredDuringSchedulingIgnoredDuringExecution: {
          // Transforms each element using the function f.
          mapNodeSelectorTerms(f): { backstage+: { affinity+: { nodeAffinity+: { requiredDuringSchedulingIgnoredDuringExecution+: { nodeSelectorTerms: std.map(f, super.nodeSelectorTerms) } } } } },
          // Helpers to construct a single item of `nodeSelectorTerms`.
          //
          // Required. A list of node selector terms. The terms are ORed.
          nodeSelectorTerms: {
            // Transforms each element using the function f.
            mapMatchExpressions(f): { matchExpressions: std.map(f, super.matchExpressions) },
            // Transforms each element using the function f.
            mapMatchFields(f): { matchFields: std.map(f, super.matchFields) },
            // Helpers to construct a single item of `matchExpressions`.
            //
            // A list of node selector requirements by node's labels.
            matchExpressions: {
              // Transforms each element using the function f.
              mapValues(f): { values: std.map(f, super.values) },
              // The label key that the selector applies to.
              withKey(key): { key: key },
              // Represents a key's relationship to a set of values. Valid operators are In, NotIn, Exists, DoesNotExist. Gt, and Lt.
              withOperator(operator): { operator: operator },
              // An array of string values. If the operator is In or NotIn, the values array must be non-empty. If the operator is Exists or DoesNotExist, the values array must be empty. If the operator is Gt or Lt, the values array must have a single element, which will be interpreted as an integer. This array is replaced during a strategic merge patch.
              withValues(values): { values: if std.isArray(v=values) then values else [values] },
              // An array of string values. If the operator is In or NotIn, the values array must be non-empty. If the operator is Exists or DoesNotExist, the values array must be empty. If the operator is Gt or Lt, the values array must have a single element, which will be interpreted as an integer. This array is replaced during a strategic merge patch.
              //
              // **Note:** This function appends passed data to existing values
              withValuesMixin(values): { values+: if std.isArray(v=values) then values else [values] },
            },
            // Helpers to construct a single item of `matchFields`.
            //
            // A list of node selector requirements by node's fields.
            matchFields: {
              // Transforms each element using the function f.
              mapValues(f): { values: std.map(f, super.values) },
              // The label key that the selector applies to.
              withKey(key): { key: key },
              // Represents a key's relationship to a set of values. Valid operators are In, NotIn, Exists, DoesNotExist. Gt, and Lt.
              withOperator(operator): { operator: operator },
              // An array of string values. If the operator is In or NotIn, the values array must be non-empty. If the operator is Exists or DoesNotExist, the values array must be empty. If the operator is Gt or Lt, the values array must have a single element, which will be interpreted as an integer. This array is replaced during a strategic merge patch.
              withValues(values): { values: if std.isArray(v=values) then values else [values] },
              // An array of string values. If the operator is In or NotIn, the values array must be non-empty. If the operator is Exists or DoesNotExist, the values array must be empty. If the operator is Gt or Lt, the values array must have a single element, which will be interpreted as an integer. This array is replaced during a strategic merge patch.
              //
              // **Note:** This function appends passed data to existing values
              withValuesMixin(values): { values+: if std.isArray(v=values) then values else [values] },
            },
            // A list of node selector requirements by node's labels.
            withMatchExpressions(matchExpressions): { matchExpressions: if std.isArray(v=matchExpressions) then matchExpressions else [matchExpressions] },
            // A list of node selector requirements by node's labels.
            //
            // **Note:** This function appends passed data to existing values
            withMatchExpressionsMixin(matchExpressions): { matchExpressions+: if std.isArray(v=matchExpressions) then matchExpressions else [matchExpressions] },
            // A list of node selector requirements by node's fields.
            withMatchFields(matchFields): { matchFields: if std.isArray(v=matchFields) then matchFields else [matchFields] },
            // A list of node selector requirements by node's fields.
            //
            // **Note:** This function appends passed data to existing values
            withMatchFieldsMixin(matchFields): { matchFields+: if std.isArray(v=matchFields) then matchFields else [matchFields] },
          },
          // Required. A list of node selector terms. The terms are ORed.
          withNodeSelectorTerms(nodeSelectorTerms): { backstage+: { affinity+: { nodeAffinity+: { requiredDuringSchedulingIgnoredDuringExecution+: { nodeSelectorTerms: if std.isArray(v=nodeSelectorTerms) then nodeSelectorTerms else [nodeSelectorTerms] } } } } },
          // Required. A list of node selector terms. The terms are ORed.
          //
          // **Note:** This function appends passed data to existing values
          withNodeSelectorTermsMixin(nodeSelectorTerms): { backstage+: { affinity+: { nodeAffinity+: { requiredDuringSchedulingIgnoredDuringExecution+: { nodeSelectorTerms+: if std.isArray(v=nodeSelectorTerms) then nodeSelectorTerms else [nodeSelectorTerms] } } } } },
        },
        // The scheduler will prefer to schedule pods to nodes that satisfy the affinity expressions specified by this field, but it may choose a node that violates one or more of the expressions. The node that is most preferred is the one with the greatest sum of weights, i.e. for each node that meets all of the scheduling requirements (resource request, requiredDuringScheduling affinity expressions, etc.), compute a sum by iterating through the elements of this field and adding "weight" to the sum if the node matches the corresponding matchExpressions; the node(s) with the highest sum are the most preferred.
        withPreferredDuringSchedulingIgnoredDuringExecution(preferredDuringSchedulingIgnoredDuringExecution): { backstage+: { affinity+: { nodeAffinity+: { preferredDuringSchedulingIgnoredDuringExecution: if std.isArray(v=preferredDuringSchedulingIgnoredDuringExecution) then preferredDuringSchedulingIgnoredDuringExecution else [preferredDuringSchedulingIgnoredDuringExecution] } } } },
        // The scheduler will prefer to schedule pods to nodes that satisfy the affinity expressions specified by this field, but it may choose a node that violates one or more of the expressions. The node that is most preferred is the one with the greatest sum of weights, i.e. for each node that meets all of the scheduling requirements (resource request, requiredDuringScheduling affinity expressions, etc.), compute a sum by iterating through the elements of this field and adding "weight" to the sum if the node matches the corresponding matchExpressions; the node(s) with the highest sum are the most preferred.
        //
        // **Note:** This function appends passed data to existing values
        withPreferredDuringSchedulingIgnoredDuringExecutionMixin(preferredDuringSchedulingIgnoredDuringExecution): { backstage+: { affinity+: { nodeAffinity+: { preferredDuringSchedulingIgnoredDuringExecution+: if std.isArray(v=preferredDuringSchedulingIgnoredDuringExecution) then preferredDuringSchedulingIgnoredDuringExecution else [preferredDuringSchedulingIgnoredDuringExecution] } } } },
        // A node selector represents the union of the results of one or more label queries over a set of nodes; that is, it represents the OR of the selectors represented by the node selector terms.
        withRequiredDuringSchedulingIgnoredDuringExecution(requiredDuringSchedulingIgnoredDuringExecution): { backstage+: { affinity+: { nodeAffinity+: { requiredDuringSchedulingIgnoredDuringExecution: requiredDuringSchedulingIgnoredDuringExecution } } } },
        // A node selector represents the union of the results of one or more label queries over a set of nodes; that is, it represents the OR of the selectors represented by the node selector terms.
        //
        // **Note:** This function merges passed data with existing values
        withRequiredDuringSchedulingIgnoredDuringExecutionMixin(requiredDuringSchedulingIgnoredDuringExecution): { backstage+: { affinity+: { nodeAffinity+: { requiredDuringSchedulingIgnoredDuringExecution+: requiredDuringSchedulingIgnoredDuringExecution } } } },
      },
      // Pod affinity is a group of inter pod affinity scheduling rules.
      podAffinity: {
        // Transforms each element using the function f.
        mapPreferredDuringSchedulingIgnoredDuringExecution(f): { backstage+: { affinity+: { podAffinity+: { preferredDuringSchedulingIgnoredDuringExecution: std.map(f, super.preferredDuringSchedulingIgnoredDuringExecution) } } } },
        // Transforms each element using the function f.
        mapRequiredDuringSchedulingIgnoredDuringExecution(f): { backstage+: { affinity+: { podAffinity+: { requiredDuringSchedulingIgnoredDuringExecution: std.map(f, super.requiredDuringSchedulingIgnoredDuringExecution) } } } },
        // Helpers to construct a single item of `preferredDuringSchedulingIgnoredDuringExecution`.
        //
        // The scheduler will prefer to schedule pods to nodes that satisfy the affinity expressions specified by this field, but it may choose a node that violates one or more of the expressions. The node that is most preferred is the one with the greatest sum of weights, i.e. for each node that meets all of the scheduling requirements (resource request, requiredDuringScheduling affinity expressions, etc.), compute a sum by iterating through the elements of this field and adding "weight" to the sum if the node has pods which matches the corresponding podAffinityTerm; the node(s) with the highest sum are the most preferred.
        preferredDuringSchedulingIgnoredDuringExecution: {
          // Defines a set of pods (namely those matching the labelSelector relative to the given namespace(s)) that this pod should be co-located (affinity) or not co-located (anti-affinity) with, where co-located is defined as running on a node whose value of the label with key <topologyKey> matches that of any node on which a pod of the set of pods is running
          podAffinityTerm: {
            // A label selector is a label query over a set of resources. The result of matchLabels and matchExpressions are ANDed. An empty label selector matches all objects. A null label selector matches no objects.
            labelSelector: {
              // Transforms each element using the function f.
              mapMatchExpressions(f): { podAffinityTerm+: { labelSelector+: { matchExpressions: std.map(f, super.matchExpressions) } } },
              // Helpers to construct a single item of `matchExpressions`.
              //
              // matchExpressions is a list of label selector requirements. The requirements are ANDed.
              matchExpressions: {
                // Transforms each element using the function f.
                mapValues(f): { values: std.map(f, super.values) },
                // key is the label key that the selector applies to.
                withKey(key): { key: key },
                // operator represents a key's relationship to a set of values. Valid operators are In, NotIn, Exists and DoesNotExist.
                withOperator(operator): { operator: operator },
                // values is an array of string values. If the operator is In or NotIn, the values array must be non-empty. If the operator is Exists or DoesNotExist, the values array must be empty. This array is replaced during a strategic merge patch.
                withValues(values): { values: if std.isArray(v=values) then values else [values] },
                // values is an array of string values. If the operator is In or NotIn, the values array must be non-empty. If the operator is Exists or DoesNotExist, the values array must be empty. This array is replaced during a strategic merge patch.
                //
                // **Note:** This function appends passed data to existing values
                withValuesMixin(values): { values+: if std.isArray(v=values) then values else [values] },
              },
              // matchExpressions is a list of label selector requirements. The requirements are ANDed.
              withMatchExpressions(matchExpressions): { podAffinityTerm+: { labelSelector+: { matchExpressions: if std.isArray(v=matchExpressions) then matchExpressions else [matchExpressions] } } },
              // matchExpressions is a list of label selector requirements. The requirements are ANDed.
              //
              // **Note:** This function appends passed data to existing values
              withMatchExpressionsMixin(matchExpressions): { podAffinityTerm+: { labelSelector+: { matchExpressions+: if std.isArray(v=matchExpressions) then matchExpressions else [matchExpressions] } } },
              // matchLabels is a map of {key,value} pairs. A single {key,value} in the matchLabels map is equivalent to an element of matchExpressions, whose key field is "key", the operator is "In", and the values array contains only "value". The requirements are ANDed.
              withMatchLabels(matchLabels): { podAffinityTerm+: { labelSelector+: { matchLabels: matchLabels } } },
              // matchLabels is a map of {key,value} pairs. A single {key,value} in the matchLabels map is equivalent to an element of matchExpressions, whose key field is "key", the operator is "In", and the values array contains only "value". The requirements are ANDed.
              //
              // **Note:** This function merges passed data with existing values
              withMatchLabelsMixin(matchLabels): { podAffinityTerm+: { labelSelector+: { matchLabels+: matchLabels } } },
            },
            // Transforms each element using the function f.
            mapMatchLabelKeys(f): { podAffinityTerm+: { matchLabelKeys: std.map(f, super.matchLabelKeys) } },
            // Transforms each element using the function f.
            mapMismatchLabelKeys(f): { podAffinityTerm+: { mismatchLabelKeys: std.map(f, super.mismatchLabelKeys) } },
            // Transforms each element using the function f.
            mapNamespaces(f): { podAffinityTerm+: { namespaces: std.map(f, super.namespaces) } },
            // A label selector is a label query over a set of resources. The result of matchLabels and matchExpressions are ANDed. An empty label selector matches all objects. A null label selector matches no objects.
            namespaceSelector: {
              // Transforms each element using the function f.
              mapMatchExpressions(f): { podAffinityTerm+: { namespaceSelector+: { matchExpressions: std.map(f, super.matchExpressions) } } },
              // Helpers to construct a single item of `matchExpressions`.
              //
              // matchExpressions is a list of label selector requirements. The requirements are ANDed.
              matchExpressions: {
                // Transforms each element using the function f.
                mapValues(f): { values: std.map(f, super.values) },
                // key is the label key that the selector applies to.
                withKey(key): { key: key },
                // operator represents a key's relationship to a set of values. Valid operators are In, NotIn, Exists and DoesNotExist.
                withOperator(operator): { operator: operator },
                // values is an array of string values. If the operator is In or NotIn, the values array must be non-empty. If the operator is Exists or DoesNotExist, the values array must be empty. This array is replaced during a strategic merge patch.
                withValues(values): { values: if std.isArray(v=values) then values else [values] },
                // values is an array of string values. If the operator is In or NotIn, the values array must be non-empty. If the operator is Exists or DoesNotExist, the values array must be empty. This array is replaced during a strategic merge patch.
                //
                // **Note:** This function appends passed data to existing values
                withValuesMixin(values): { values+: if std.isArray(v=values) then values else [values] },
              },
              // matchExpressions is a list of label selector requirements. The requirements are ANDed.
              withMatchExpressions(matchExpressions): { podAffinityTerm+: { namespaceSelector+: { matchExpressions: if std.isArray(v=matchExpressions) then matchExpressions else [matchExpressions] } } },
              // matchExpressions is a list of label selector requirements. The requirements are ANDed.
              //
              // **Note:** This function appends passed data to existing values
              withMatchExpressionsMixin(matchExpressions): { podAffinityTerm+: { namespaceSelector+: { matchExpressions+: if std.isArray(v=matchExpressions) then matchExpressions else [matchExpressions] } } },
              // matchLabels is a map of {key,value} pairs. A single {key,value} in the matchLabels map is equivalent to an element of matchExpressions, whose key field is "key", the operator is "In", and the values array contains only "value". The requirements are ANDed.
              withMatchLabels(matchLabels): { podAffinityTerm+: { namespaceSelector+: { matchLabels: matchLabels } } },
              // matchLabels is a map of {key,value} pairs. A single {key,value} in the matchLabels map is equivalent to an element of matchExpressions, whose key field is "key", the operator is "In", and the values array contains only "value". The requirements are ANDed.
              //
              // **Note:** This function merges passed data with existing values
              withMatchLabelsMixin(matchLabels): { podAffinityTerm+: { namespaceSelector+: { matchLabels+: matchLabels } } },
            },
            // A label selector is a label query over a set of resources. The result of matchLabels and matchExpressions are ANDed. An empty label selector matches all objects. A null label selector matches no objects.
            withLabelSelector(labelSelector): { podAffinityTerm+: { labelSelector: labelSelector } },
            // A label selector is a label query over a set of resources. The result of matchLabels and matchExpressions are ANDed. An empty label selector matches all objects. A null label selector matches no objects.
            //
            // **Note:** This function merges passed data with existing values
            withLabelSelectorMixin(labelSelector): { podAffinityTerm+: { labelSelector+: labelSelector } },
            // MatchLabelKeys is a set of pod label keys to select which pods will be taken into consideration. The keys are used to lookup values from the incoming pod labels, those key-value labels are merged with `labelSelector` as `key in (value)` to select the group of existing pods which pods will be taken into consideration for the incoming pod's pod (anti) affinity. Keys that don't exist in the incoming pod labels will be ignored. The default value is empty. The same key is forbidden to exist in both matchLabelKeys and labelSelector. Also, matchLabelKeys cannot be set when labelSelector isn't set.
            withMatchLabelKeys(matchLabelKeys): { podAffinityTerm+: { matchLabelKeys: if std.isArray(v=matchLabelKeys) then matchLabelKeys else [matchLabelKeys] } },
            // MatchLabelKeys is a set of pod label keys to select which pods will be taken into consideration. The keys are used to lookup values from the incoming pod labels, those key-value labels are merged with `labelSelector` as `key in (value)` to select the group of existing pods which pods will be taken into consideration for the incoming pod's pod (anti) affinity. Keys that don't exist in the incoming pod labels will be ignored. The default value is empty. The same key is forbidden to exist in both matchLabelKeys and labelSelector. Also, matchLabelKeys cannot be set when labelSelector isn't set.
            //
            // **Note:** This function appends passed data to existing values
            withMatchLabelKeysMixin(matchLabelKeys): { podAffinityTerm+: { matchLabelKeys+: if std.isArray(v=matchLabelKeys) then matchLabelKeys else [matchLabelKeys] } },
            // MismatchLabelKeys is a set of pod label keys to select which pods will be taken into consideration. The keys are used to lookup values from the incoming pod labels, those key-value labels are merged with `labelSelector` as `key notin (value)` to select the group of existing pods which pods will be taken into consideration for the incoming pod's pod (anti) affinity. Keys that don't exist in the incoming pod labels will be ignored. The default value is empty. The same key is forbidden to exist in both mismatchLabelKeys and labelSelector. Also, mismatchLabelKeys cannot be set when labelSelector isn't set.
            withMismatchLabelKeys(mismatchLabelKeys): { podAffinityTerm+: { mismatchLabelKeys: if std.isArray(v=mismatchLabelKeys) then mismatchLabelKeys else [mismatchLabelKeys] } },
            // MismatchLabelKeys is a set of pod label keys to select which pods will be taken into consideration. The keys are used to lookup values from the incoming pod labels, those key-value labels are merged with `labelSelector` as `key notin (value)` to select the group of existing pods which pods will be taken into consideration for the incoming pod's pod (anti) affinity. Keys that don't exist in the incoming pod labels will be ignored. The default value is empty. The same key is forbidden to exist in both mismatchLabelKeys and labelSelector. Also, mismatchLabelKeys cannot be set when labelSelector isn't set.
            //
            // **Note:** This function appends passed data to existing values
            withMismatchLabelKeysMixin(mismatchLabelKeys): { podAffinityTerm+: { mismatchLabelKeys+: if std.isArray(v=mismatchLabelKeys) then mismatchLabelKeys else [mismatchLabelKeys] } },
            // A label selector is a label query over a set of resources. The result of matchLabels and matchExpressions are ANDed. An empty label selector matches all objects. A null label selector matches no objects.
            withNamespaceSelector(namespaceSelector): { podAffinityTerm+: { namespaceSelector: namespaceSelector } },
            // A label selector is a label query over a set of resources. The result of matchLabels and matchExpressions are ANDed. An empty label selector matches all objects. A null label selector matches no objects.
            //
            // **Note:** This function merges passed data with existing values
            withNamespaceSelectorMixin(namespaceSelector): { podAffinityTerm+: { namespaceSelector+: namespaceSelector } },
            // namespaces specifies a static list of namespace names that the term applies to. The term is applied to the union of the namespaces listed in this field and the ones selected by namespaceSelector. null or empty namespaces list and null namespaceSelector means "this pod's namespace".
            withNamespaces(namespaces): { podAffinityTerm+: { namespaces: if std.isArray(v=namespaces) then namespaces else [namespaces] } },
            // namespaces specifies a static list of namespace names that the term applies to. The term is applied to the union of the namespaces listed in this field and the ones selected by namespaceSelector. null or empty namespaces list and null namespaceSelector means "this pod's namespace".
            //
            // **Note:** This function appends passed data to existing values
            withNamespacesMixin(namespaces): { podAffinityTerm+: { namespaces+: if std.isArray(v=namespaces) then namespaces else [namespaces] } },
            // This pod should be co-located (affinity) or not co-located (anti-affinity) with the pods matching the labelSelector in the specified namespaces, where co-located is defined as running on a node whose value of the label with key topologyKey matches that of any node on which any of the selected pods is running. Empty topologyKey is not allowed.
            withTopologyKey(topologyKey): { podAffinityTerm+: { topologyKey: topologyKey } },
          },
          // Defines a set of pods (namely those matching the labelSelector relative to the given namespace(s)) that this pod should be co-located (affinity) or not co-located (anti-affinity) with, where co-located is defined as running on a node whose value of the label with key <topologyKey> matches that of any node on which a pod of the set of pods is running
          withPodAffinityTerm(podAffinityTerm): { podAffinityTerm: podAffinityTerm },
          // Defines a set of pods (namely those matching the labelSelector relative to the given namespace(s)) that this pod should be co-located (affinity) or not co-located (anti-affinity) with, where co-located is defined as running on a node whose value of the label with key <topologyKey> matches that of any node on which a pod of the set of pods is running
          //
          // **Note:** This function merges passed data with existing values
          withPodAffinityTermMixin(podAffinityTerm): { podAffinityTerm+: podAffinityTerm },
          // weight associated with matching the corresponding podAffinityTerm, in the range 1-100.
          withWeight(weight): { weight: weight },
        },
        // Helpers to construct a single item of `requiredDuringSchedulingIgnoredDuringExecution`.
        //
        // If the affinity requirements specified by this field are not met at scheduling time, the pod will not be scheduled onto the node. If the affinity requirements specified by this field cease to be met at some point during pod execution (e.g. due to a pod label update), the system may or may not try to eventually evict the pod from its node. When there are multiple elements, the lists of nodes corresponding to each podAffinityTerm are intersected, i.e. all terms must be satisfied.
        requiredDuringSchedulingIgnoredDuringExecution: {
          // A label selector is a label query over a set of resources. The result of matchLabels and matchExpressions are ANDed. An empty label selector matches all objects. A null label selector matches no objects.
          labelSelector: {
            // Transforms each element using the function f.
            mapMatchExpressions(f): { labelSelector+: { matchExpressions: std.map(f, super.matchExpressions) } },
            // Helpers to construct a single item of `matchExpressions`.
            //
            // matchExpressions is a list of label selector requirements. The requirements are ANDed.
            matchExpressions: {
              // Transforms each element using the function f.
              mapValues(f): { values: std.map(f, super.values) },
              // key is the label key that the selector applies to.
              withKey(key): { key: key },
              // operator represents a key's relationship to a set of values. Valid operators are In, NotIn, Exists and DoesNotExist.
              withOperator(operator): { operator: operator },
              // values is an array of string values. If the operator is In or NotIn, the values array must be non-empty. If the operator is Exists or DoesNotExist, the values array must be empty. This array is replaced during a strategic merge patch.
              withValues(values): { values: if std.isArray(v=values) then values else [values] },
              // values is an array of string values. If the operator is In or NotIn, the values array must be non-empty. If the operator is Exists or DoesNotExist, the values array must be empty. This array is replaced during a strategic merge patch.
              //
              // **Note:** This function appends passed data to existing values
              withValuesMixin(values): { values+: if std.isArray(v=values) then values else [values] },
            },
            // matchExpressions is a list of label selector requirements. The requirements are ANDed.
            withMatchExpressions(matchExpressions): { labelSelector+: { matchExpressions: if std.isArray(v=matchExpressions) then matchExpressions else [matchExpressions] } },
            // matchExpressions is a list of label selector requirements. The requirements are ANDed.
            //
            // **Note:** This function appends passed data to existing values
            withMatchExpressionsMixin(matchExpressions): { labelSelector+: { matchExpressions+: if std.isArray(v=matchExpressions) then matchExpressions else [matchExpressions] } },
            // matchLabels is a map of {key,value} pairs. A single {key,value} in the matchLabels map is equivalent to an element of matchExpressions, whose key field is "key", the operator is "In", and the values array contains only "value". The requirements are ANDed.
            withMatchLabels(matchLabels): { labelSelector+: { matchLabels: matchLabels } },
            // matchLabels is a map of {key,value} pairs. A single {key,value} in the matchLabels map is equivalent to an element of matchExpressions, whose key field is "key", the operator is "In", and the values array contains only "value". The requirements are ANDed.
            //
            // **Note:** This function merges passed data with existing values
            withMatchLabelsMixin(matchLabels): { labelSelector+: { matchLabels+: matchLabels } },
          },
          // Transforms each element using the function f.
          mapMatchLabelKeys(f): { matchLabelKeys: std.map(f, super.matchLabelKeys) },
          // Transforms each element using the function f.
          mapMismatchLabelKeys(f): { mismatchLabelKeys: std.map(f, super.mismatchLabelKeys) },
          // Transforms each element using the function f.
          mapNamespaces(f): { namespaces: std.map(f, super.namespaces) },
          // A label selector is a label query over a set of resources. The result of matchLabels and matchExpressions are ANDed. An empty label selector matches all objects. A null label selector matches no objects.
          namespaceSelector: {
            // Transforms each element using the function f.
            mapMatchExpressions(f): { namespaceSelector+: { matchExpressions: std.map(f, super.matchExpressions) } },
            // Helpers to construct a single item of `matchExpressions`.
            //
            // matchExpressions is a list of label selector requirements. The requirements are ANDed.
            matchExpressions: {
              // Transforms each element using the function f.
              mapValues(f): { values: std.map(f, super.values) },
              // key is the label key that the selector applies to.
              withKey(key): { key: key },
              // operator represents a key's relationship to a set of values. Valid operators are In, NotIn, Exists and DoesNotExist.
              withOperator(operator): { operator: operator },
              // values is an array of string values. If the operator is In or NotIn, the values array must be non-empty. If the operator is Exists or DoesNotExist, the values array must be empty. This array is replaced during a strategic merge patch.
              withValues(values): { values: if std.isArray(v=values) then values else [values] },
              // values is an array of string values. If the operator is In or NotIn, the values array must be non-empty. If the operator is Exists or DoesNotExist, the values array must be empty. This array is replaced during a strategic merge patch.
              //
              // **Note:** This function appends passed data to existing values
              withValuesMixin(values): { values+: if std.isArray(v=values) then values else [values] },
            },
            // matchExpressions is a list of label selector requirements. The requirements are ANDed.
            withMatchExpressions(matchExpressions): { namespaceSelector+: { matchExpressions: if std.isArray(v=matchExpressions) then matchExpressions else [matchExpressions] } },
            // matchExpressions is a list of label selector requirements. The requirements are ANDed.
            //
            // **Note:** This function appends passed data to existing values
            withMatchExpressionsMixin(matchExpressions): { namespaceSelector+: { matchExpressions+: if std.isArray(v=matchExpressions) then matchExpressions else [matchExpressions] } },
            // matchLabels is a map of {key,value} pairs. A single {key,value} in the matchLabels map is equivalent to an element of matchExpressions, whose key field is "key", the operator is "In", and the values array contains only "value". The requirements are ANDed.
            withMatchLabels(matchLabels): { namespaceSelector+: { matchLabels: matchLabels } },
            // matchLabels is a map of {key,value} pairs. A single {key,value} in the matchLabels map is equivalent to an element of matchExpressions, whose key field is "key", the operator is "In", and the values array contains only "value". The requirements are ANDed.
            //
            // **Note:** This function merges passed data with existing values
            withMatchLabelsMixin(matchLabels): { namespaceSelector+: { matchLabels+: matchLabels } },
          },
          // A label selector is a label query over a set of resources. The result of matchLabels and matchExpressions are ANDed. An empty label selector matches all objects. A null label selector matches no objects.
          withLabelSelector(labelSelector): { labelSelector: labelSelector },
          // A label selector is a label query over a set of resources. The result of matchLabels and matchExpressions are ANDed. An empty label selector matches all objects. A null label selector matches no objects.
          //
          // **Note:** This function merges passed data with existing values
          withLabelSelectorMixin(labelSelector): { labelSelector+: labelSelector },
          // MatchLabelKeys is a set of pod label keys to select which pods will be taken into consideration. The keys are used to lookup values from the incoming pod labels, those key-value labels are merged with `labelSelector` as `key in (value)` to select the group of existing pods which pods will be taken into consideration for the incoming pod's pod (anti) affinity. Keys that don't exist in the incoming pod labels will be ignored. The default value is empty. The same key is forbidden to exist in both matchLabelKeys and labelSelector. Also, matchLabelKeys cannot be set when labelSelector isn't set.
          withMatchLabelKeys(matchLabelKeys): { matchLabelKeys: if std.isArray(v=matchLabelKeys) then matchLabelKeys else [matchLabelKeys] },
          // MatchLabelKeys is a set of pod label keys to select which pods will be taken into consideration. The keys are used to lookup values from the incoming pod labels, those key-value labels are merged with `labelSelector` as `key in (value)` to select the group of existing pods which pods will be taken into consideration for the incoming pod's pod (anti) affinity. Keys that don't exist in the incoming pod labels will be ignored. The default value is empty. The same key is forbidden to exist in both matchLabelKeys and labelSelector. Also, matchLabelKeys cannot be set when labelSelector isn't set.
          //
          // **Note:** This function appends passed data to existing values
          withMatchLabelKeysMixin(matchLabelKeys): { matchLabelKeys+: if std.isArray(v=matchLabelKeys) then matchLabelKeys else [matchLabelKeys] },
          // MismatchLabelKeys is a set of pod label keys to select which pods will be taken into consideration. The keys are used to lookup values from the incoming pod labels, those key-value labels are merged with `labelSelector` as `key notin (value)` to select the group of existing pods which pods will be taken into consideration for the incoming pod's pod (anti) affinity. Keys that don't exist in the incoming pod labels will be ignored. The default value is empty. The same key is forbidden to exist in both mismatchLabelKeys and labelSelector. Also, mismatchLabelKeys cannot be set when labelSelector isn't set.
          withMismatchLabelKeys(mismatchLabelKeys): { mismatchLabelKeys: if std.isArray(v=mismatchLabelKeys) then mismatchLabelKeys else [mismatchLabelKeys] },
          // MismatchLabelKeys is a set of pod label keys to select which pods will be taken into consideration. The keys are used to lookup values from the incoming pod labels, those key-value labels are merged with `labelSelector` as `key notin (value)` to select the group of existing pods which pods will be taken into consideration for the incoming pod's pod (anti) affinity. Keys that don't exist in the incoming pod labels will be ignored. The default value is empty. The same key is forbidden to exist in both mismatchLabelKeys and labelSelector. Also, mismatchLabelKeys cannot be set when labelSelector isn't set.
          //
          // **Note:** This function appends passed data to existing values
          withMismatchLabelKeysMixin(mismatchLabelKeys): { mismatchLabelKeys+: if std.isArray(v=mismatchLabelKeys) then mismatchLabelKeys else [mismatchLabelKeys] },
          // A label selector is a label query over a set of resources. The result of matchLabels and matchExpressions are ANDed. An empty label selector matches all objects. A null label selector matches no objects.
          withNamespaceSelector(namespaceSelector): { namespaceSelector: namespaceSelector },
          // A label selector is a label query over a set of resources. The result of matchLabels and matchExpressions are ANDed. An empty label selector matches all objects. A null label selector matches no objects.
          //
          // **Note:** This function merges passed data with existing values
          withNamespaceSelectorMixin(namespaceSelector): { namespaceSelector+: namespaceSelector },
          // namespaces specifies a static list of namespace names that the term applies to. The term is applied to the union of the namespaces listed in this field and the ones selected by namespaceSelector. null or empty namespaces list and null namespaceSelector means "this pod's namespace".
          withNamespaces(namespaces): { namespaces: if std.isArray(v=namespaces) then namespaces else [namespaces] },
          // namespaces specifies a static list of namespace names that the term applies to. The term is applied to the union of the namespaces listed in this field and the ones selected by namespaceSelector. null or empty namespaces list and null namespaceSelector means "this pod's namespace".
          //
          // **Note:** This function appends passed data to existing values
          withNamespacesMixin(namespaces): { namespaces+: if std.isArray(v=namespaces) then namespaces else [namespaces] },
          // This pod should be co-located (affinity) or not co-located (anti-affinity) with the pods matching the labelSelector in the specified namespaces, where co-located is defined as running on a node whose value of the label with key topologyKey matches that of any node on which any of the selected pods is running. Empty topologyKey is not allowed.
          withTopologyKey(topologyKey): { topologyKey: topologyKey },
        },
        // The scheduler will prefer to schedule pods to nodes that satisfy the affinity expressions specified by this field, but it may choose a node that violates one or more of the expressions. The node that is most preferred is the one with the greatest sum of weights, i.e. for each node that meets all of the scheduling requirements (resource request, requiredDuringScheduling affinity expressions, etc.), compute a sum by iterating through the elements of this field and adding "weight" to the sum if the node has pods which matches the corresponding podAffinityTerm; the node(s) with the highest sum are the most preferred.
        withPreferredDuringSchedulingIgnoredDuringExecution(preferredDuringSchedulingIgnoredDuringExecution): { backstage+: { affinity+: { podAffinity+: { preferredDuringSchedulingIgnoredDuringExecution: if std.isArray(v=preferredDuringSchedulingIgnoredDuringExecution) then preferredDuringSchedulingIgnoredDuringExecution else [preferredDuringSchedulingIgnoredDuringExecution] } } } },
        // The scheduler will prefer to schedule pods to nodes that satisfy the affinity expressions specified by this field, but it may choose a node that violates one or more of the expressions. The node that is most preferred is the one with the greatest sum of weights, i.e. for each node that meets all of the scheduling requirements (resource request, requiredDuringScheduling affinity expressions, etc.), compute a sum by iterating through the elements of this field and adding "weight" to the sum if the node has pods which matches the corresponding podAffinityTerm; the node(s) with the highest sum are the most preferred.
        //
        // **Note:** This function appends passed data to existing values
        withPreferredDuringSchedulingIgnoredDuringExecutionMixin(preferredDuringSchedulingIgnoredDuringExecution): { backstage+: { affinity+: { podAffinity+: { preferredDuringSchedulingIgnoredDuringExecution+: if std.isArray(v=preferredDuringSchedulingIgnoredDuringExecution) then preferredDuringSchedulingIgnoredDuringExecution else [preferredDuringSchedulingIgnoredDuringExecution] } } } },
        // If the affinity requirements specified by this field are not met at scheduling time, the pod will not be scheduled onto the node. If the affinity requirements specified by this field cease to be met at some point during pod execution (e.g. due to a pod label update), the system may or may not try to eventually evict the pod from its node. When there are multiple elements, the lists of nodes corresponding to each podAffinityTerm are intersected, i.e. all terms must be satisfied.
        withRequiredDuringSchedulingIgnoredDuringExecution(requiredDuringSchedulingIgnoredDuringExecution): { backstage+: { affinity+: { podAffinity+: { requiredDuringSchedulingIgnoredDuringExecution: if std.isArray(v=requiredDuringSchedulingIgnoredDuringExecution) then requiredDuringSchedulingIgnoredDuringExecution else [requiredDuringSchedulingIgnoredDuringExecution] } } } },
        // If the affinity requirements specified by this field are not met at scheduling time, the pod will not be scheduled onto the node. If the affinity requirements specified by this field cease to be met at some point during pod execution (e.g. due to a pod label update), the system may or may not try to eventually evict the pod from its node. When there are multiple elements, the lists of nodes corresponding to each podAffinityTerm are intersected, i.e. all terms must be satisfied.
        //
        // **Note:** This function appends passed data to existing values
        withRequiredDuringSchedulingIgnoredDuringExecutionMixin(requiredDuringSchedulingIgnoredDuringExecution): { backstage+: { affinity+: { podAffinity+: { requiredDuringSchedulingIgnoredDuringExecution+: if std.isArray(v=requiredDuringSchedulingIgnoredDuringExecution) then requiredDuringSchedulingIgnoredDuringExecution else [requiredDuringSchedulingIgnoredDuringExecution] } } } },
      },
      // Pod anti affinity is a group of inter pod anti affinity scheduling rules.
      podAntiAffinity: {
        // Transforms each element using the function f.
        mapPreferredDuringSchedulingIgnoredDuringExecution(f): { backstage+: { affinity+: { podAntiAffinity+: { preferredDuringSchedulingIgnoredDuringExecution: std.map(f, super.preferredDuringSchedulingIgnoredDuringExecution) } } } },
        // Transforms each element using the function f.
        mapRequiredDuringSchedulingIgnoredDuringExecution(f): { backstage+: { affinity+: { podAntiAffinity+: { requiredDuringSchedulingIgnoredDuringExecution: std.map(f, super.requiredDuringSchedulingIgnoredDuringExecution) } } } },
        // Helpers to construct a single item of `preferredDuringSchedulingIgnoredDuringExecution`.
        //
        // The scheduler will prefer to schedule pods to nodes that satisfy the anti-affinity expressions specified by this field, but it may choose a node that violates one or more of the expressions. The node that is most preferred is the one with the greatest sum of weights, i.e. for each node that meets all of the scheduling requirements (resource request, requiredDuringScheduling anti-affinity expressions, etc.), compute a sum by iterating through the elements of this field and adding "weight" to the sum if the node has pods which matches the corresponding podAffinityTerm; the node(s) with the highest sum are the most preferred.
        preferredDuringSchedulingIgnoredDuringExecution: {
          // Defines a set of pods (namely those matching the labelSelector relative to the given namespace(s)) that this pod should be co-located (affinity) or not co-located (anti-affinity) with, where co-located is defined as running on a node whose value of the label with key <topologyKey> matches that of any node on which a pod of the set of pods is running
          podAffinityTerm: {
            // A label selector is a label query over a set of resources. The result of matchLabels and matchExpressions are ANDed. An empty label selector matches all objects. A null label selector matches no objects.
            labelSelector: {
              // Transforms each element using the function f.
              mapMatchExpressions(f): { podAffinityTerm+: { labelSelector+: { matchExpressions: std.map(f, super.matchExpressions) } } },
              // Helpers to construct a single item of `matchExpressions`.
              //
              // matchExpressions is a list of label selector requirements. The requirements are ANDed.
              matchExpressions: {
                // Transforms each element using the function f.
                mapValues(f): { values: std.map(f, super.values) },
                // key is the label key that the selector applies to.
                withKey(key): { key: key },
                // operator represents a key's relationship to a set of values. Valid operators are In, NotIn, Exists and DoesNotExist.
                withOperator(operator): { operator: operator },
                // values is an array of string values. If the operator is In or NotIn, the values array must be non-empty. If the operator is Exists or DoesNotExist, the values array must be empty. This array is replaced during a strategic merge patch.
                withValues(values): { values: if std.isArray(v=values) then values else [values] },
                // values is an array of string values. If the operator is In or NotIn, the values array must be non-empty. If the operator is Exists or DoesNotExist, the values array must be empty. This array is replaced during a strategic merge patch.
                //
                // **Note:** This function appends passed data to existing values
                withValuesMixin(values): { values+: if std.isArray(v=values) then values else [values] },
              },
              // matchExpressions is a list of label selector requirements. The requirements are ANDed.
              withMatchExpressions(matchExpressions): { podAffinityTerm+: { labelSelector+: { matchExpressions: if std.isArray(v=matchExpressions) then matchExpressions else [matchExpressions] } } },
              // matchExpressions is a list of label selector requirements. The requirements are ANDed.
              //
              // **Note:** This function appends passed data to existing values
              withMatchExpressionsMixin(matchExpressions): { podAffinityTerm+: { labelSelector+: { matchExpressions+: if std.isArray(v=matchExpressions) then matchExpressions else [matchExpressions] } } },
              // matchLabels is a map of {key,value} pairs. A single {key,value} in the matchLabels map is equivalent to an element of matchExpressions, whose key field is "key", the operator is "In", and the values array contains only "value". The requirements are ANDed.
              withMatchLabels(matchLabels): { podAffinityTerm+: { labelSelector+: { matchLabels: matchLabels } } },
              // matchLabels is a map of {key,value} pairs. A single {key,value} in the matchLabels map is equivalent to an element of matchExpressions, whose key field is "key", the operator is "In", and the values array contains only "value". The requirements are ANDed.
              //
              // **Note:** This function merges passed data with existing values
              withMatchLabelsMixin(matchLabels): { podAffinityTerm+: { labelSelector+: { matchLabels+: matchLabels } } },
            },
            // Transforms each element using the function f.
            mapMatchLabelKeys(f): { podAffinityTerm+: { matchLabelKeys: std.map(f, super.matchLabelKeys) } },
            // Transforms each element using the function f.
            mapMismatchLabelKeys(f): { podAffinityTerm+: { mismatchLabelKeys: std.map(f, super.mismatchLabelKeys) } },
            // Transforms each element using the function f.
            mapNamespaces(f): { podAffinityTerm+: { namespaces: std.map(f, super.namespaces) } },
            // A label selector is a label query over a set of resources. The result of matchLabels and matchExpressions are ANDed. An empty label selector matches all objects. A null label selector matches no objects.
            namespaceSelector: {
              // Transforms each element using the function f.
              mapMatchExpressions(f): { podAffinityTerm+: { namespaceSelector+: { matchExpressions: std.map(f, super.matchExpressions) } } },
              // Helpers to construct a single item of `matchExpressions`.
              //
              // matchExpressions is a list of label selector requirements. The requirements are ANDed.
              matchExpressions: {
                // Transforms each element using the function f.
                mapValues(f): { values: std.map(f, super.values) },
                // key is the label key that the selector applies to.
                withKey(key): { key: key },
                // operator represents a key's relationship to a set of values. Valid operators are In, NotIn, Exists and DoesNotExist.
                withOperator(operator): { operator: operator },
                // values is an array of string values. If the operator is In or NotIn, the values array must be non-empty. If the operator is Exists or DoesNotExist, the values array must be empty. This array is replaced during a strategic merge patch.
                withValues(values): { values: if std.isArray(v=values) then values else [values] },
                // values is an array of string values. If the operator is In or NotIn, the values array must be non-empty. If the operator is Exists or DoesNotExist, the values array must be empty. This array is replaced during a strategic merge patch.
                //
                // **Note:** This function appends passed data to existing values
                withValuesMixin(values): { values+: if std.isArray(v=values) then values else [values] },
              },
              // matchExpressions is a list of label selector requirements. The requirements are ANDed.
              withMatchExpressions(matchExpressions): { podAffinityTerm+: { namespaceSelector+: { matchExpressions: if std.isArray(v=matchExpressions) then matchExpressions else [matchExpressions] } } },
              // matchExpressions is a list of label selector requirements. The requirements are ANDed.
              //
              // **Note:** This function appends passed data to existing values
              withMatchExpressionsMixin(matchExpressions): { podAffinityTerm+: { namespaceSelector+: { matchExpressions+: if std.isArray(v=matchExpressions) then matchExpressions else [matchExpressions] } } },
              // matchLabels is a map of {key,value} pairs. A single {key,value} in the matchLabels map is equivalent to an element of matchExpressions, whose key field is "key", the operator is "In", and the values array contains only "value". The requirements are ANDed.
              withMatchLabels(matchLabels): { podAffinityTerm+: { namespaceSelector+: { matchLabels: matchLabels } } },
              // matchLabels is a map of {key,value} pairs. A single {key,value} in the matchLabels map is equivalent to an element of matchExpressions, whose key field is "key", the operator is "In", and the values array contains only "value". The requirements are ANDed.
              //
              // **Note:** This function merges passed data with existing values
              withMatchLabelsMixin(matchLabels): { podAffinityTerm+: { namespaceSelector+: { matchLabels+: matchLabels } } },
            },
            // A label selector is a label query over a set of resources. The result of matchLabels and matchExpressions are ANDed. An empty label selector matches all objects. A null label selector matches no objects.
            withLabelSelector(labelSelector): { podAffinityTerm+: { labelSelector: labelSelector } },
            // A label selector is a label query over a set of resources. The result of matchLabels and matchExpressions are ANDed. An empty label selector matches all objects. A null label selector matches no objects.
            //
            // **Note:** This function merges passed data with existing values
            withLabelSelectorMixin(labelSelector): { podAffinityTerm+: { labelSelector+: labelSelector } },
            // MatchLabelKeys is a set of pod label keys to select which pods will be taken into consideration. The keys are used to lookup values from the incoming pod labels, those key-value labels are merged with `labelSelector` as `key in (value)` to select the group of existing pods which pods will be taken into consideration for the incoming pod's pod (anti) affinity. Keys that don't exist in the incoming pod labels will be ignored. The default value is empty. The same key is forbidden to exist in both matchLabelKeys and labelSelector. Also, matchLabelKeys cannot be set when labelSelector isn't set.
            withMatchLabelKeys(matchLabelKeys): { podAffinityTerm+: { matchLabelKeys: if std.isArray(v=matchLabelKeys) then matchLabelKeys else [matchLabelKeys] } },
            // MatchLabelKeys is a set of pod label keys to select which pods will be taken into consideration. The keys are used to lookup values from the incoming pod labels, those key-value labels are merged with `labelSelector` as `key in (value)` to select the group of existing pods which pods will be taken into consideration for the incoming pod's pod (anti) affinity. Keys that don't exist in the incoming pod labels will be ignored. The default value is empty. The same key is forbidden to exist in both matchLabelKeys and labelSelector. Also, matchLabelKeys cannot be set when labelSelector isn't set.
            //
            // **Note:** This function appends passed data to existing values
            withMatchLabelKeysMixin(matchLabelKeys): { podAffinityTerm+: { matchLabelKeys+: if std.isArray(v=matchLabelKeys) then matchLabelKeys else [matchLabelKeys] } },
            // MismatchLabelKeys is a set of pod label keys to select which pods will be taken into consideration. The keys are used to lookup values from the incoming pod labels, those key-value labels are merged with `labelSelector` as `key notin (value)` to select the group of existing pods which pods will be taken into consideration for the incoming pod's pod (anti) affinity. Keys that don't exist in the incoming pod labels will be ignored. The default value is empty. The same key is forbidden to exist in both mismatchLabelKeys and labelSelector. Also, mismatchLabelKeys cannot be set when labelSelector isn't set.
            withMismatchLabelKeys(mismatchLabelKeys): { podAffinityTerm+: { mismatchLabelKeys: if std.isArray(v=mismatchLabelKeys) then mismatchLabelKeys else [mismatchLabelKeys] } },
            // MismatchLabelKeys is a set of pod label keys to select which pods will be taken into consideration. The keys are used to lookup values from the incoming pod labels, those key-value labels are merged with `labelSelector` as `key notin (value)` to select the group of existing pods which pods will be taken into consideration for the incoming pod's pod (anti) affinity. Keys that don't exist in the incoming pod labels will be ignored. The default value is empty. The same key is forbidden to exist in both mismatchLabelKeys and labelSelector. Also, mismatchLabelKeys cannot be set when labelSelector isn't set.
            //
            // **Note:** This function appends passed data to existing values
            withMismatchLabelKeysMixin(mismatchLabelKeys): { podAffinityTerm+: { mismatchLabelKeys+: if std.isArray(v=mismatchLabelKeys) then mismatchLabelKeys else [mismatchLabelKeys] } },
            // A label selector is a label query over a set of resources. The result of matchLabels and matchExpressions are ANDed. An empty label selector matches all objects. A null label selector matches no objects.
            withNamespaceSelector(namespaceSelector): { podAffinityTerm+: { namespaceSelector: namespaceSelector } },
            // A label selector is a label query over a set of resources. The result of matchLabels and matchExpressions are ANDed. An empty label selector matches all objects. A null label selector matches no objects.
            //
            // **Note:** This function merges passed data with existing values
            withNamespaceSelectorMixin(namespaceSelector): { podAffinityTerm+: { namespaceSelector+: namespaceSelector } },
            // namespaces specifies a static list of namespace names that the term applies to. The term is applied to the union of the namespaces listed in this field and the ones selected by namespaceSelector. null or empty namespaces list and null namespaceSelector means "this pod's namespace".
            withNamespaces(namespaces): { podAffinityTerm+: { namespaces: if std.isArray(v=namespaces) then namespaces else [namespaces] } },
            // namespaces specifies a static list of namespace names that the term applies to. The term is applied to the union of the namespaces listed in this field and the ones selected by namespaceSelector. null or empty namespaces list and null namespaceSelector means "this pod's namespace".
            //
            // **Note:** This function appends passed data to existing values
            withNamespacesMixin(namespaces): { podAffinityTerm+: { namespaces+: if std.isArray(v=namespaces) then namespaces else [namespaces] } },
            // This pod should be co-located (affinity) or not co-located (anti-affinity) with the pods matching the labelSelector in the specified namespaces, where co-located is defined as running on a node whose value of the label with key topologyKey matches that of any node on which any of the selected pods is running. Empty topologyKey is not allowed.
            withTopologyKey(topologyKey): { podAffinityTerm+: { topologyKey: topologyKey } },
          },
          // Defines a set of pods (namely those matching the labelSelector relative to the given namespace(s)) that this pod should be co-located (affinity) or not co-located (anti-affinity) with, where co-located is defined as running on a node whose value of the label with key <topologyKey> matches that of any node on which a pod of the set of pods is running
          withPodAffinityTerm(podAffinityTerm): { podAffinityTerm: podAffinityTerm },
          // Defines a set of pods (namely those matching the labelSelector relative to the given namespace(s)) that this pod should be co-located (affinity) or not co-located (anti-affinity) with, where co-located is defined as running on a node whose value of the label with key <topologyKey> matches that of any node on which a pod of the set of pods is running
          //
          // **Note:** This function merges passed data with existing values
          withPodAffinityTermMixin(podAffinityTerm): { podAffinityTerm+: podAffinityTerm },
          // weight associated with matching the corresponding podAffinityTerm, in the range 1-100.
          withWeight(weight): { weight: weight },
        },
        // Helpers to construct a single item of `requiredDuringSchedulingIgnoredDuringExecution`.
        //
        // If the anti-affinity requirements specified by this field are not met at scheduling time, the pod will not be scheduled onto the node. If the anti-affinity requirements specified by this field cease to be met at some point during pod execution (e.g. due to a pod label update), the system may or may not try to eventually evict the pod from its node. When there are multiple elements, the lists of nodes corresponding to each podAffinityTerm are intersected, i.e. all terms must be satisfied.
        requiredDuringSchedulingIgnoredDuringExecution: {
          // A label selector is a label query over a set of resources. The result of matchLabels and matchExpressions are ANDed. An empty label selector matches all objects. A null label selector matches no objects.
          labelSelector: {
            // Transforms each element using the function f.
            mapMatchExpressions(f): { labelSelector+: { matchExpressions: std.map(f, super.matchExpressions) } },
            // Helpers to construct a single item of `matchExpressions`.
            //
            // matchExpressions is a list of label selector requirements. The requirements are ANDed.
            matchExpressions: {
              // Transforms each element using the function f.
              mapValues(f): { values: std.map(f, super.values) },
              // key is the label key that the selector applies to.
              withKey(key): { key: key },
              // operator represents a key's relationship to a set of values. Valid operators are In, NotIn, Exists and DoesNotExist.
              withOperator(operator): { operator: operator },
              // values is an array of string values. If the operator is In or NotIn, the values array must be non-empty. If the operator is Exists or DoesNotExist, the values array must be empty. This array is replaced during a strategic merge patch.
              withValues(values): { values: if std.isArray(v=values) then values else [values] },
              // values is an array of string values. If the operator is In or NotIn, the values array must be non-empty. If the operator is Exists or DoesNotExist, the values array must be empty. This array is replaced during a strategic merge patch.
              //
              // **Note:** This function appends passed data to existing values
              withValuesMixin(values): { values+: if std.isArray(v=values) then values else [values] },
            },
            // matchExpressions is a list of label selector requirements. The requirements are ANDed.
            withMatchExpressions(matchExpressions): { labelSelector+: { matchExpressions: if std.isArray(v=matchExpressions) then matchExpressions else [matchExpressions] } },
            // matchExpressions is a list of label selector requirements. The requirements are ANDed.
            //
            // **Note:** This function appends passed data to existing values
            withMatchExpressionsMixin(matchExpressions): { labelSelector+: { matchExpressions+: if std.isArray(v=matchExpressions) then matchExpressions else [matchExpressions] } },
            // matchLabels is a map of {key,value} pairs. A single {key,value} in the matchLabels map is equivalent to an element of matchExpressions, whose key field is "key", the operator is "In", and the values array contains only "value". The requirements are ANDed.
            withMatchLabels(matchLabels): { labelSelector+: { matchLabels: matchLabels } },
            // matchLabels is a map of {key,value} pairs. A single {key,value} in the matchLabels map is equivalent to an element of matchExpressions, whose key field is "key", the operator is "In", and the values array contains only "value". The requirements are ANDed.
            //
            // **Note:** This function merges passed data with existing values
            withMatchLabelsMixin(matchLabels): { labelSelector+: { matchLabels+: matchLabels } },
          },
          // Transforms each element using the function f.
          mapMatchLabelKeys(f): { matchLabelKeys: std.map(f, super.matchLabelKeys) },
          // Transforms each element using the function f.
          mapMismatchLabelKeys(f): { mismatchLabelKeys: std.map(f, super.mismatchLabelKeys) },
          // Transforms each element using the function f.
          mapNamespaces(f): { namespaces: std.map(f, super.namespaces) },
          // A label selector is a label query over a set of resources. The result of matchLabels and matchExpressions are ANDed. An empty label selector matches all objects. A null label selector matches no objects.
          namespaceSelector: {
            // Transforms each element using the function f.
            mapMatchExpressions(f): { namespaceSelector+: { matchExpressions: std.map(f, super.matchExpressions) } },
            // Helpers to construct a single item of `matchExpressions`.
            //
            // matchExpressions is a list of label selector requirements. The requirements are ANDed.
            matchExpressions: {
              // Transforms each element using the function f.
              mapValues(f): { values: std.map(f, super.values) },
              // key is the label key that the selector applies to.
              withKey(key): { key: key },
              // operator represents a key's relationship to a set of values. Valid operators are In, NotIn, Exists and DoesNotExist.
              withOperator(operator): { operator: operator },
              // values is an array of string values. If the operator is In or NotIn, the values array must be non-empty. If the operator is Exists or DoesNotExist, the values array must be empty. This array is replaced during a strategic merge patch.
              withValues(values): { values: if std.isArray(v=values) then values else [values] },
              // values is an array of string values. If the operator is In or NotIn, the values array must be non-empty. If the operator is Exists or DoesNotExist, the values array must be empty. This array is replaced during a strategic merge patch.
              //
              // **Note:** This function appends passed data to existing values
              withValuesMixin(values): { values+: if std.isArray(v=values) then values else [values] },
            },
            // matchExpressions is a list of label selector requirements. The requirements are ANDed.
            withMatchExpressions(matchExpressions): { namespaceSelector+: { matchExpressions: if std.isArray(v=matchExpressions) then matchExpressions else [matchExpressions] } },
            // matchExpressions is a list of label selector requirements. The requirements are ANDed.
            //
            // **Note:** This function appends passed data to existing values
            withMatchExpressionsMixin(matchExpressions): { namespaceSelector+: { matchExpressions+: if std.isArray(v=matchExpressions) then matchExpressions else [matchExpressions] } },
            // matchLabels is a map of {key,value} pairs. A single {key,value} in the matchLabels map is equivalent to an element of matchExpressions, whose key field is "key", the operator is "In", and the values array contains only "value". The requirements are ANDed.
            withMatchLabels(matchLabels): { namespaceSelector+: { matchLabels: matchLabels } },
            // matchLabels is a map of {key,value} pairs. A single {key,value} in the matchLabels map is equivalent to an element of matchExpressions, whose key field is "key", the operator is "In", and the values array contains only "value". The requirements are ANDed.
            //
            // **Note:** This function merges passed data with existing values
            withMatchLabelsMixin(matchLabels): { namespaceSelector+: { matchLabels+: matchLabels } },
          },
          // A label selector is a label query over a set of resources. The result of matchLabels and matchExpressions are ANDed. An empty label selector matches all objects. A null label selector matches no objects.
          withLabelSelector(labelSelector): { labelSelector: labelSelector },
          // A label selector is a label query over a set of resources. The result of matchLabels and matchExpressions are ANDed. An empty label selector matches all objects. A null label selector matches no objects.
          //
          // **Note:** This function merges passed data with existing values
          withLabelSelectorMixin(labelSelector): { labelSelector+: labelSelector },
          // MatchLabelKeys is a set of pod label keys to select which pods will be taken into consideration. The keys are used to lookup values from the incoming pod labels, those key-value labels are merged with `labelSelector` as `key in (value)` to select the group of existing pods which pods will be taken into consideration for the incoming pod's pod (anti) affinity. Keys that don't exist in the incoming pod labels will be ignored. The default value is empty. The same key is forbidden to exist in both matchLabelKeys and labelSelector. Also, matchLabelKeys cannot be set when labelSelector isn't set.
          withMatchLabelKeys(matchLabelKeys): { matchLabelKeys: if std.isArray(v=matchLabelKeys) then matchLabelKeys else [matchLabelKeys] },
          // MatchLabelKeys is a set of pod label keys to select which pods will be taken into consideration. The keys are used to lookup values from the incoming pod labels, those key-value labels are merged with `labelSelector` as `key in (value)` to select the group of existing pods which pods will be taken into consideration for the incoming pod's pod (anti) affinity. Keys that don't exist in the incoming pod labels will be ignored. The default value is empty. The same key is forbidden to exist in both matchLabelKeys and labelSelector. Also, matchLabelKeys cannot be set when labelSelector isn't set.
          //
          // **Note:** This function appends passed data to existing values
          withMatchLabelKeysMixin(matchLabelKeys): { matchLabelKeys+: if std.isArray(v=matchLabelKeys) then matchLabelKeys else [matchLabelKeys] },
          // MismatchLabelKeys is a set of pod label keys to select which pods will be taken into consideration. The keys are used to lookup values from the incoming pod labels, those key-value labels are merged with `labelSelector` as `key notin (value)` to select the group of existing pods which pods will be taken into consideration for the incoming pod's pod (anti) affinity. Keys that don't exist in the incoming pod labels will be ignored. The default value is empty. The same key is forbidden to exist in both mismatchLabelKeys and labelSelector. Also, mismatchLabelKeys cannot be set when labelSelector isn't set.
          withMismatchLabelKeys(mismatchLabelKeys): { mismatchLabelKeys: if std.isArray(v=mismatchLabelKeys) then mismatchLabelKeys else [mismatchLabelKeys] },
          // MismatchLabelKeys is a set of pod label keys to select which pods will be taken into consideration. The keys are used to lookup values from the incoming pod labels, those key-value labels are merged with `labelSelector` as `key notin (value)` to select the group of existing pods which pods will be taken into consideration for the incoming pod's pod (anti) affinity. Keys that don't exist in the incoming pod labels will be ignored. The default value is empty. The same key is forbidden to exist in both mismatchLabelKeys and labelSelector. Also, mismatchLabelKeys cannot be set when labelSelector isn't set.
          //
          // **Note:** This function appends passed data to existing values
          withMismatchLabelKeysMixin(mismatchLabelKeys): { mismatchLabelKeys+: if std.isArray(v=mismatchLabelKeys) then mismatchLabelKeys else [mismatchLabelKeys] },
          // A label selector is a label query over a set of resources. The result of matchLabels and matchExpressions are ANDed. An empty label selector matches all objects. A null label selector matches no objects.
          withNamespaceSelector(namespaceSelector): { namespaceSelector: namespaceSelector },
          // A label selector is a label query over a set of resources. The result of matchLabels and matchExpressions are ANDed. An empty label selector matches all objects. A null label selector matches no objects.
          //
          // **Note:** This function merges passed data with existing values
          withNamespaceSelectorMixin(namespaceSelector): { namespaceSelector+: namespaceSelector },
          // namespaces specifies a static list of namespace names that the term applies to. The term is applied to the union of the namespaces listed in this field and the ones selected by namespaceSelector. null or empty namespaces list and null namespaceSelector means "this pod's namespace".
          withNamespaces(namespaces): { namespaces: if std.isArray(v=namespaces) then namespaces else [namespaces] },
          // namespaces specifies a static list of namespace names that the term applies to. The term is applied to the union of the namespaces listed in this field and the ones selected by namespaceSelector. null or empty namespaces list and null namespaceSelector means "this pod's namespace".
          //
          // **Note:** This function appends passed data to existing values
          withNamespacesMixin(namespaces): { namespaces+: if std.isArray(v=namespaces) then namespaces else [namespaces] },
          // This pod should be co-located (affinity) or not co-located (anti-affinity) with the pods matching the labelSelector in the specified namespaces, where co-located is defined as running on a node whose value of the label with key topologyKey matches that of any node on which any of the selected pods is running. Empty topologyKey is not allowed.
          withTopologyKey(topologyKey): { topologyKey: topologyKey },
        },
        // The scheduler will prefer to schedule pods to nodes that satisfy the anti-affinity expressions specified by this field, but it may choose a node that violates one or more of the expressions. The node that is most preferred is the one with the greatest sum of weights, i.e. for each node that meets all of the scheduling requirements (resource request, requiredDuringScheduling anti-affinity expressions, etc.), compute a sum by iterating through the elements of this field and adding "weight" to the sum if the node has pods which matches the corresponding podAffinityTerm; the node(s) with the highest sum are the most preferred.
        withPreferredDuringSchedulingIgnoredDuringExecution(preferredDuringSchedulingIgnoredDuringExecution): { backstage+: { affinity+: { podAntiAffinity+: { preferredDuringSchedulingIgnoredDuringExecution: if std.isArray(v=preferredDuringSchedulingIgnoredDuringExecution) then preferredDuringSchedulingIgnoredDuringExecution else [preferredDuringSchedulingIgnoredDuringExecution] } } } },
        // The scheduler will prefer to schedule pods to nodes that satisfy the anti-affinity expressions specified by this field, but it may choose a node that violates one or more of the expressions. The node that is most preferred is the one with the greatest sum of weights, i.e. for each node that meets all of the scheduling requirements (resource request, requiredDuringScheduling anti-affinity expressions, etc.), compute a sum by iterating through the elements of this field and adding "weight" to the sum if the node has pods which matches the corresponding podAffinityTerm; the node(s) with the highest sum are the most preferred.
        //
        // **Note:** This function appends passed data to existing values
        withPreferredDuringSchedulingIgnoredDuringExecutionMixin(preferredDuringSchedulingIgnoredDuringExecution): { backstage+: { affinity+: { podAntiAffinity+: { preferredDuringSchedulingIgnoredDuringExecution+: if std.isArray(v=preferredDuringSchedulingIgnoredDuringExecution) then preferredDuringSchedulingIgnoredDuringExecution else [preferredDuringSchedulingIgnoredDuringExecution] } } } },
        // If the anti-affinity requirements specified by this field are not met at scheduling time, the pod will not be scheduled onto the node. If the anti-affinity requirements specified by this field cease to be met at some point during pod execution (e.g. due to a pod label update), the system may or may not try to eventually evict the pod from its node. When there are multiple elements, the lists of nodes corresponding to each podAffinityTerm are intersected, i.e. all terms must be satisfied.
        withRequiredDuringSchedulingIgnoredDuringExecution(requiredDuringSchedulingIgnoredDuringExecution): { backstage+: { affinity+: { podAntiAffinity+: { requiredDuringSchedulingIgnoredDuringExecution: if std.isArray(v=requiredDuringSchedulingIgnoredDuringExecution) then requiredDuringSchedulingIgnoredDuringExecution else [requiredDuringSchedulingIgnoredDuringExecution] } } } },
        // If the anti-affinity requirements specified by this field are not met at scheduling time, the pod will not be scheduled onto the node. If the anti-affinity requirements specified by this field cease to be met at some point during pod execution (e.g. due to a pod label update), the system may or may not try to eventually evict the pod from its node. When there are multiple elements, the lists of nodes corresponding to each podAffinityTerm are intersected, i.e. all terms must be satisfied.
        //
        // **Note:** This function appends passed data to existing values
        withRequiredDuringSchedulingIgnoredDuringExecutionMixin(requiredDuringSchedulingIgnoredDuringExecution): { backstage+: { affinity+: { podAntiAffinity+: { requiredDuringSchedulingIgnoredDuringExecution+: if std.isArray(v=requiredDuringSchedulingIgnoredDuringExecution) then requiredDuringSchedulingIgnoredDuringExecution else [requiredDuringSchedulingIgnoredDuringExecution] } } } },
      },
      // Node affinity is a group of node affinity scheduling rules.
      withNodeAffinity(nodeAffinity): { backstage+: { affinity+: { nodeAffinity: nodeAffinity } } },
      // Node affinity is a group of node affinity scheduling rules.
      //
      // **Note:** This function merges passed data with existing values
      withNodeAffinityMixin(nodeAffinity): { backstage+: { affinity+: { nodeAffinity+: nodeAffinity } } },
      // Pod affinity is a group of inter pod affinity scheduling rules.
      withPodAffinity(podAffinity): { backstage+: { affinity+: { podAffinity: podAffinity } } },
      // Pod affinity is a group of inter pod affinity scheduling rules.
      //
      // **Note:** This function merges passed data with existing values
      withPodAffinityMixin(podAffinity): { backstage+: { affinity+: { podAffinity+: podAffinity } } },
      // Pod anti affinity is a group of inter pod anti affinity scheduling rules.
      withPodAntiAffinity(podAntiAffinity): { backstage+: { affinity+: { podAntiAffinity: podAntiAffinity } } },
      // Pod anti affinity is a group of inter pod anti affinity scheduling rules.
      //
      // **Note:** This function merges passed data with existing values
      withPodAntiAffinityMixin(podAntiAffinity): { backstage+: { affinity+: { podAntiAffinity+: podAntiAffinity } } },
    },
    // Autoscaling parameters
    autoscaling: {
      // Backstage Autoscaling: Enable autoscaling
      //
      // Default: `false`
      withEnabled(enabled): { backstage+: { autoscaling+: { enabled: enabled } } },
      // Maximum number of Backstage pod replicas that the autoscaler is allowed to scale up to
      //
      // Default: `100`
      withMaxReplicas(maxReplicas): { backstage+: { autoscaling+: { maxReplicas: maxReplicas } } },
      // Minimum number of Backstage pod replicas that the autoscaler is allowed to scale down to
      //
      // Default: `1`
      withMinReplicas(minReplicas): { backstage+: { autoscaling+: { minReplicas: minReplicas } } },
      // Percentage of CPU that each Backstage pod should be using on average before the autoscaler decides to scale
      //
      // Default: `80`
      withTargetCPUUtilizationPercentage(targetCPUUtilizationPercentage): { backstage+: { autoscaling+: { targetCPUUtilizationPercentage: targetCPUUtilizationPercentage } } },
      // Percentage of memory that each Backstage pod should be using on average before the autoscaler decides to scale
      withTargetMemoryUtilizationPercentage(targetMemoryUtilizationPercentage): { backstage+: { autoscaling+: { targetMemoryUtilizationPercentage: targetMemoryUtilizationPercentage } } },
    },
    // Container ports on the Deployment
    containerPorts: {
      // Backstage backend port.
      //
      // Default: `7007`
      withBackend(backend): { backstage+: { containerPorts+: { backend: backend } } },
    },
    // SecurityContext holds security configuration that will be applied to a container. Some fields are present in both SecurityContext and PodSecurityContext.  When both are set, the values in SecurityContext take precedence.
    containerSecurityContext: {
      // AppArmorProfile defines a pod or container's AppArmor settings.
      appArmorProfile: {
        // localhostProfile indicates a profile loaded on the node that should be used. The profile must be preconfigured on the node to work. Must match the loaded name of the profile. Must be set if and only if type is "Localhost".
        withLocalhostProfile(localhostProfile): { backstage+: { containerSecurityContext+: { appArmorProfile+: { localhostProfile: localhostProfile } } } },
        // type indicates which kind of AppArmor profile will be applied. Valid options are:
        //   Localhost - a profile pre-loaded on the node.
        //   RuntimeDefault - the container runtime's default profile.
        //   Unconfined - no AppArmor enforcement.
        withType(type): { backstage+: { containerSecurityContext+: { appArmorProfile+: { type: type } } } },
      },
      // Adds and removes POSIX capabilities from running containers.
      capabilities: {
        // Transforms each element using the function f.
        mapAdd(f): { backstage+: { containerSecurityContext+: { capabilities+: { add: std.map(f, super.add) } } } },
        // Transforms each element using the function f.
        mapDrop(f): { backstage+: { containerSecurityContext+: { capabilities+: { drop: std.map(f, super.drop) } } } },
        // Added capabilities
        withAdd(add): { backstage+: { containerSecurityContext+: { capabilities+: { add: if std.isArray(v=add) then add else [add] } } } },
        // Added capabilities
        //
        // **Note:** This function appends passed data to existing values
        withAddMixin(add): { backstage+: { containerSecurityContext+: { capabilities+: { add+: if std.isArray(v=add) then add else [add] } } } },
        // Removed capabilities
        withDrop(drop): { backstage+: { containerSecurityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } } },
        // Removed capabilities
        //
        // **Note:** This function appends passed data to existing values
        withDropMixin(drop): { backstage+: { containerSecurityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } } },
      },
      // SELinuxOptions are the labels to be applied to the container
      seLinuxOptions: {
        // Level is SELinux level label that applies to the container.
        withLevel(level): { backstage+: { containerSecurityContext+: { seLinuxOptions+: { level: level } } } },
        // Role is a SELinux role label that applies to the container.
        withRole(role): { backstage+: { containerSecurityContext+: { seLinuxOptions+: { role: role } } } },
        // Type is a SELinux type label that applies to the container.
        withType(type): { backstage+: { containerSecurityContext+: { seLinuxOptions+: { type: type } } } },
        // User is a SELinux user label that applies to the container.
        withUser(user): { backstage+: { containerSecurityContext+: { seLinuxOptions+: { user: user } } } },
      },
      // SeccompProfile defines a pod/container's seccomp profile settings. Only one profile source may be set.
      seccompProfile: {
        // localhostProfile indicates a profile defined in a file on the node should be used. The profile must be preconfigured on the node to work. Must be a descending path, relative to the kubelet's configured seccomp profile location. Must be set if type is "Localhost". Must NOT be set for any other type.
        withLocalhostProfile(localhostProfile): { backstage+: { containerSecurityContext+: { seccompProfile+: { localhostProfile: localhostProfile } } } },
        // type indicates which kind of seccomp profile will be applied. Valid options are:
        //
        // Localhost - a profile defined in a file on the node should be used. RuntimeDefault - the container runtime default profile should be used. Unconfined - no profile should be applied.
        withType(type): { backstage+: { containerSecurityContext+: { seccompProfile+: { type: type } } } },
      },
      // WindowsSecurityContextOptions contain Windows-specific options and credentials.
      windowsOptions: {
        // GMSACredentialSpec is where the GMSA admission webhook (https://github.com/kubernetes-sigs/windows-gmsa) inlines the contents of the GMSA credential spec named by the GMSACredentialSpecName field.
        withGmsaCredentialSpec(gmsaCredentialSpec): { backstage+: { containerSecurityContext+: { windowsOptions+: { gmsaCredentialSpec: gmsaCredentialSpec } } } },
        // GMSACredentialSpecName is the name of the GMSA credential spec to use.
        withGmsaCredentialSpecName(gmsaCredentialSpecName): { backstage+: { containerSecurityContext+: { windowsOptions+: { gmsaCredentialSpecName: gmsaCredentialSpecName } } } },
        // HostProcess determines if a container should be run as a 'Host Process' container. All of a Pod's containers must have the same effective HostProcess value (it is not allowed to have a mix of HostProcess containers and non-HostProcess containers). In addition, if HostProcess is true then HostNetwork must also be set to true.
        withHostProcess(hostProcess): { backstage+: { containerSecurityContext+: { windowsOptions+: { hostProcess: hostProcess } } } },
        // The UserName in Windows to run the entrypoint of the container process. Defaults to the user specified in image metadata if unspecified. May also be set in PodSecurityContext. If set in both SecurityContext and PodSecurityContext, the value specified in SecurityContext takes precedence.
        withRunAsUserName(runAsUserName): { backstage+: { containerSecurityContext+: { windowsOptions+: { runAsUserName: runAsUserName } } } },
      },
      // AllowPrivilegeEscalation controls whether a process can gain more privileges than its parent process. This bool directly controls if the no_new_privs flag will be set on the container process. AllowPrivilegeEscalation is true always when the container is: 1) run as Privileged 2) has CAP_SYS_ADMIN Note that this field cannot be set when spec.os.name is windows.
      withAllowPrivilegeEscalation(allowPrivilegeEscalation): { backstage+: { containerSecurityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } } },
      // AppArmorProfile defines a pod or container's AppArmor settings.
      withAppArmorProfile(appArmorProfile): { backstage+: { containerSecurityContext+: { appArmorProfile: appArmorProfile } } },
      // AppArmorProfile defines a pod or container's AppArmor settings.
      //
      // **Note:** This function merges passed data with existing values
      withAppArmorProfileMixin(appArmorProfile): { backstage+: { containerSecurityContext+: { appArmorProfile+: appArmorProfile } } },
      // Adds and removes POSIX capabilities from running containers.
      withCapabilities(capabilities): { backstage+: { containerSecurityContext+: { capabilities: capabilities } } },
      // Adds and removes POSIX capabilities from running containers.
      //
      // **Note:** This function merges passed data with existing values
      withCapabilitiesMixin(capabilities): { backstage+: { containerSecurityContext+: { capabilities+: capabilities } } },
      // Run container in privileged mode. Processes in privileged containers are essentially equivalent to root on the host. Defaults to false. Note that this field cannot be set when spec.os.name is windows.
      withPrivileged(privileged): { backstage+: { containerSecurityContext+: { privileged: privileged } } },
      // procMount denotes the type of proc mount to use for the containers. The default value is Default which uses the container runtime defaults for readonly paths and masked paths. This requires the ProcMountType feature flag to be enabled. Note that this field cannot be set when spec.os.name is windows.
      withProcMount(procMount): { backstage+: { containerSecurityContext+: { procMount: procMount } } },
      // Whether this container has a read-only root filesystem. Default is false. Note that this field cannot be set when spec.os.name is windows.
      withReadOnlyRootFilesystem(readOnlyRootFilesystem): { backstage+: { containerSecurityContext+: { readOnlyRootFilesystem: readOnlyRootFilesystem } } },
      // The GID to run the entrypoint of the container process. Uses runtime default if unset. May also be set in PodSecurityContext.  If set in both SecurityContext and PodSecurityContext, the value specified in SecurityContext takes precedence. Note that this field cannot be set when spec.os.name is windows.
      withRunAsGroup(runAsGroup): { backstage+: { containerSecurityContext+: { runAsGroup: runAsGroup } } },
      // Indicates that the container must run as a non-root user. If true, the Kubelet will validate the image at runtime to ensure that it does not run as UID 0 (root) and fail to start the container if it does. If unset or false, no such validation will be performed. May also be set in PodSecurityContext.  If set in both SecurityContext and PodSecurityContext, the value specified in SecurityContext takes precedence.
      withRunAsNonRoot(runAsNonRoot): { backstage+: { containerSecurityContext+: { runAsNonRoot: runAsNonRoot } } },
      // The UID to run the entrypoint of the container process. Defaults to user specified in image metadata if unspecified. May also be set in PodSecurityContext.  If set in both SecurityContext and PodSecurityContext, the value specified in SecurityContext takes precedence. Note that this field cannot be set when spec.os.name is windows.
      withRunAsUser(runAsUser): { backstage+: { containerSecurityContext+: { runAsUser: runAsUser } } },
      // SELinuxOptions are the labels to be applied to the container
      withSeLinuxOptions(seLinuxOptions): { backstage+: { containerSecurityContext+: { seLinuxOptions: seLinuxOptions } } },
      // SELinuxOptions are the labels to be applied to the container
      //
      // **Note:** This function merges passed data with existing values
      withSeLinuxOptionsMixin(seLinuxOptions): { backstage+: { containerSecurityContext+: { seLinuxOptions+: seLinuxOptions } } },
      // SeccompProfile defines a pod/container's seccomp profile settings. Only one profile source may be set.
      withSeccompProfile(seccompProfile): { backstage+: { containerSecurityContext+: { seccompProfile: seccompProfile } } },
      // SeccompProfile defines a pod/container's seccomp profile settings. Only one profile source may be set.
      //
      // **Note:** This function merges passed data with existing values
      withSeccompProfileMixin(seccompProfile): { backstage+: { containerSecurityContext+: { seccompProfile+: seccompProfile } } },
      // WindowsSecurityContextOptions contain Windows-specific options and credentials.
      withWindowsOptions(windowsOptions): { backstage+: { containerSecurityContext+: { windowsOptions: windowsOptions } } },
      // WindowsSecurityContextOptions contain Windows-specific options and credentials.
      //
      // **Note:** This function merges passed data with existing values
      withWindowsOptionsMixin(windowsOptions): { backstage+: { containerSecurityContext+: { windowsOptions+: windowsOptions } } },
    },
    // Helpers to construct a single item of `extraAppConfig`.
    //
    // Extra app configuration files to inline into command arguments
    extraAppConfig: {
      withConfigMapRef(configMapRef): { configMapRef: configMapRef },
      withFilename(filename): { filename: filename },
    },
    // Helpers to construct a single item of `extraContainers`.
    //
    // Deployment sidecars.
    extraContainers: {
      // Helpers to construct a single item of `env`.
      //
      // List of environment variables to set in the container. Cannot be updated.
      env: {
        // EnvVarSource represents a source for the value of an EnvVar.
        valueFrom: {
          // Selects a key from a ConfigMap.
          configMapKeyRef: {
            // The key to select.
            withKey(key): { valueFrom+: { configMapKeyRef+: { key: key } } },
            // Name of the referent. This field is effectively required, but due to backwards compatibility is allowed to be empty. Instances of this type with an empty value here are almost certainly wrong. More info: https://kubernetes.io/docs/concepts/overview/working-with-objects/names/#names
            withName(name): { valueFrom+: { configMapKeyRef+: { name: name } } },
            // Specify whether the ConfigMap or its key must be defined
            withOptional(optional): { valueFrom+: { configMapKeyRef+: { optional: optional } } },
          },
          // ObjectFieldSelector selects an APIVersioned field of an object.
          fieldRef: {
            // Version of the schema the FieldPath is written in terms of, defaults to "v1".
            withApiVersion(apiVersion): { valueFrom+: { fieldRef+: { apiVersion: apiVersion } } },
            // Path of the field to select in the specified API version.
            withFieldPath(fieldPath): { valueFrom+: { fieldRef+: { fieldPath: fieldPath } } },
          },
          // ResourceFieldSelector represents container resources (cpu, memory) and their output format
          resourceFieldRef: {
            // Container name: required for volumes, optional for env vars
            withContainerName(containerName): { valueFrom+: { resourceFieldRef+: { containerName: containerName } } },
            withDivisor(divisor): { valueFrom+: { resourceFieldRef+: { divisor: divisor } } },
            // Required: resource to select
            withResource(resource): { valueFrom+: { resourceFieldRef+: { resource: resource } } },
          },
          // SecretKeySelector selects a key of a Secret.
          secretKeyRef: {
            // The key of the secret to select from.  Must be a valid secret key.
            withKey(key): { valueFrom+: { secretKeyRef+: { key: key } } },
            // Name of the referent. This field is effectively required, but due to backwards compatibility is allowed to be empty. Instances of this type with an empty value here are almost certainly wrong. More info: https://kubernetes.io/docs/concepts/overview/working-with-objects/names/#names
            withName(name): { valueFrom+: { secretKeyRef+: { name: name } } },
            // Specify whether the Secret or its key must be defined
            withOptional(optional): { valueFrom+: { secretKeyRef+: { optional: optional } } },
          },
          // Selects a key from a ConfigMap.
          withConfigMapKeyRef(configMapKeyRef): { valueFrom+: { configMapKeyRef: configMapKeyRef } },
          // Selects a key from a ConfigMap.
          //
          // **Note:** This function merges passed data with existing values
          withConfigMapKeyRefMixin(configMapKeyRef): { valueFrom+: { configMapKeyRef+: configMapKeyRef } },
          // ObjectFieldSelector selects an APIVersioned field of an object.
          withFieldRef(fieldRef): { valueFrom+: { fieldRef: fieldRef } },
          // ObjectFieldSelector selects an APIVersioned field of an object.
          //
          // **Note:** This function merges passed data with existing values
          withFieldRefMixin(fieldRef): { valueFrom+: { fieldRef+: fieldRef } },
          // ResourceFieldSelector represents container resources (cpu, memory) and their output format
          withResourceFieldRef(resourceFieldRef): { valueFrom+: { resourceFieldRef: resourceFieldRef } },
          // ResourceFieldSelector represents container resources (cpu, memory) and their output format
          //
          // **Note:** This function merges passed data with existing values
          withResourceFieldRefMixin(resourceFieldRef): { valueFrom+: { resourceFieldRef+: resourceFieldRef } },
          // SecretKeySelector selects a key of a Secret.
          withSecretKeyRef(secretKeyRef): { valueFrom+: { secretKeyRef: secretKeyRef } },
          // SecretKeySelector selects a key of a Secret.
          //
          // **Note:** This function merges passed data with existing values
          withSecretKeyRefMixin(secretKeyRef): { valueFrom+: { secretKeyRef+: secretKeyRef } },
        },
        // Name of the environment variable. Must be a C_IDENTIFIER.
        withName(name): { name: name },
        // Variable references $(VAR_NAME) are expanded using the previously defined environment variables in the container and any service environment variables. If a variable cannot be resolved, the reference in the input string will be unchanged. Double $$ are reduced to a single $, which allows for escaping the $(VAR_NAME) syntax: i.e. "$$(VAR_NAME)" will produce the string literal "$(VAR_NAME)". Escaped references will never be expanded, regardless of whether the variable exists or not. Defaults to "".
        withValue(value): { value: value },
        // EnvVarSource represents a source for the value of an EnvVar.
        withValueFrom(valueFrom): { valueFrom: valueFrom },
        // EnvVarSource represents a source for the value of an EnvVar.
        //
        // **Note:** This function merges passed data with existing values
        withValueFromMixin(valueFrom): { valueFrom+: valueFrom },
      },
      // Helpers to construct a single item of `envFrom`.
      //
      // List of sources to populate environment variables in the container. The keys defined within a source must be a C_IDENTIFIER. All invalid keys will be reported as an event when the container is starting. When a key exists in multiple sources, the value associated with the last source will take precedence. Values defined by an Env with a duplicate key will take precedence. Cannot be updated.
      envFrom: {
        // ConfigMapEnvSource selects a ConfigMap to populate the environment variables with.
        //
        // The contents of the target ConfigMap's Data field will represent the key-value pairs as environment variables.
        configMapRef: {
          // Name of the referent. This field is effectively required, but due to backwards compatibility is allowed to be empty. Instances of this type with an empty value here are almost certainly wrong. More info: https://kubernetes.io/docs/concepts/overview/working-with-objects/names/#names
          withName(name): { configMapRef+: { name: name } },
          // Specify whether the ConfigMap must be defined
          withOptional(optional): { configMapRef+: { optional: optional } },
        },
        // SecretEnvSource selects a Secret to populate the environment variables with.
        //
        // The contents of the target Secret's Data field will represent the key-value pairs as environment variables.
        secretRef: {
          // Name of the referent. This field is effectively required, but due to backwards compatibility is allowed to be empty. Instances of this type with an empty value here are almost certainly wrong. More info: https://kubernetes.io/docs/concepts/overview/working-with-objects/names/#names
          withName(name): { secretRef+: { name: name } },
          // Specify whether the Secret must be defined
          withOptional(optional): { secretRef+: { optional: optional } },
        },
        // ConfigMapEnvSource selects a ConfigMap to populate the environment variables with.
        //
        // The contents of the target ConfigMap's Data field will represent the key-value pairs as environment variables.
        withConfigMapRef(configMapRef): { configMapRef: configMapRef },
        // ConfigMapEnvSource selects a ConfigMap to populate the environment variables with.
        //
        // The contents of the target ConfigMap's Data field will represent the key-value pairs as environment variables.
        //
        // **Note:** This function merges passed data with existing values
        withConfigMapRefMixin(configMapRef): { configMapRef+: configMapRef },
        // Optional text to prepend to the name of each environment variable. Must be a C_IDENTIFIER.
        withPrefix(prefix): { prefix: prefix },
        // SecretEnvSource selects a Secret to populate the environment variables with.
        //
        // The contents of the target Secret's Data field will represent the key-value pairs as environment variables.
        withSecretRef(secretRef): { secretRef: secretRef },
        // SecretEnvSource selects a Secret to populate the environment variables with.
        //
        // The contents of the target Secret's Data field will represent the key-value pairs as environment variables.
        //
        // **Note:** This function merges passed data with existing values
        withSecretRefMixin(secretRef): { secretRef+: secretRef },
      },
      // Lifecycle describes actions that the management system should take in response to container lifecycle events. For the PostStart and PreStop lifecycle handlers, management of the container blocks until the action is complete, unless the container process fails, in which case the handler is aborted.
      lifecycle: {
        // LifecycleHandler defines a specific action that should be taken in a lifecycle hook. One and only one of the fields, except TCPSocket must be specified.
        postStart: {
          // ExecAction describes a "run in container" action.
          exec: {
            // Transforms each element using the function f.
            mapCommand(f): { lifecycle+: { postStart+: { exec+: { command: std.map(f, super.command) } } } },
            // Command is the command line to execute inside the container, the working directory for the command  is root ('/') in the container's filesystem. The command is simply exec'd, it is not run inside a shell, so traditional shell instructions ('|', etc) won't work. To use a shell, you need to explicitly call out to that shell. Exit status of 0 is treated as live/healthy and non-zero is unhealthy.
            withCommand(command): { lifecycle+: { postStart+: { exec+: { command: if std.isArray(v=command) then command else [command] } } } },
            // Command is the command line to execute inside the container, the working directory for the command  is root ('/') in the container's filesystem. The command is simply exec'd, it is not run inside a shell, so traditional shell instructions ('|', etc) won't work. To use a shell, you need to explicitly call out to that shell. Exit status of 0 is treated as live/healthy and non-zero is unhealthy.
            //
            // **Note:** This function appends passed data to existing values
            withCommandMixin(command): { lifecycle+: { postStart+: { exec+: { command+: if std.isArray(v=command) then command else [command] } } } },
          },
          // HTTPGetAction describes an action based on HTTP Get requests.
          httpGet: {
            // Helpers to construct a single item of `httpHeaders`.
            //
            // Custom headers to set in the request. HTTP allows repeated headers.
            httpHeaders: {
              // The header field name. This will be canonicalized upon output, so case-variant names will be understood as the same header.
              withName(name): { name: name },
              // The header field value
              withValue(value): { value: value },
            },
            // Transforms each element using the function f.
            mapHttpHeaders(f): { lifecycle+: { postStart+: { httpGet+: { httpHeaders: std.map(f, super.httpHeaders) } } } },
            // Transforms the element whose `name` matches using transformFunc.
            mapHttpHeadersByName(name, transformFunc): { lifecycle+: { postStart+: { httpGet+: { httpHeaders: [if c.name == name then transformFunc(c) else c for c in super.httpHeaders] } } } },
            // Host name to connect to, defaults to the pod IP. You probably want to set "Host" in httpHeaders instead.
            withHost(host): { lifecycle+: { postStart+: { httpGet+: { host: host } } } },
            // Custom headers to set in the request. HTTP allows repeated headers.
            withHttpHeaders(httpHeaders): { lifecycle+: { postStart+: { httpGet+: { httpHeaders: if std.isArray(v=httpHeaders) then httpHeaders else [httpHeaders] } } } },
            // Custom headers to set in the request. HTTP allows repeated headers.
            //
            // **Note:** This function appends passed data to existing values
            withHttpHeadersMixin(httpHeaders): { lifecycle+: { postStart+: { httpGet+: { httpHeaders+: if std.isArray(v=httpHeaders) then httpHeaders else [httpHeaders] } } } },
            // Path to access on the HTTP server.
            withPath(path): { lifecycle+: { postStart+: { httpGet+: { path: path } } } },
            withPort(port): { lifecycle+: { postStart+: { httpGet+: { port: port } } } },
            // Scheme to use for connecting to the host. Defaults to HTTP.
            withScheme(scheme): { lifecycle+: { postStart+: { httpGet+: { scheme: scheme } } } },
          },
          // SleepAction describes a "sleep" action.
          sleep: {
            // Seconds is the number of seconds to sleep.
            withSeconds(seconds): { lifecycle+: { postStart+: { sleep+: { seconds: seconds } } } },
          },
          // TCPSocketAction describes an action based on opening a socket
          tcpSocket: {
            // Optional: Host name to connect to, defaults to the pod IP.
            withHost(host): { lifecycle+: { postStart+: { tcpSocket+: { host: host } } } },
            withPort(port): { lifecycle+: { postStart+: { tcpSocket+: { port: port } } } },
          },
          // ExecAction describes a "run in container" action.
          withExec(exec): { lifecycle+: { postStart+: { exec: exec } } },
          // ExecAction describes a "run in container" action.
          //
          // **Note:** This function merges passed data with existing values
          withExecMixin(exec): { lifecycle+: { postStart+: { exec+: exec } } },
          // HTTPGetAction describes an action based on HTTP Get requests.
          withHttpGet(httpGet): { lifecycle+: { postStart+: { httpGet: httpGet } } },
          // HTTPGetAction describes an action based on HTTP Get requests.
          //
          // **Note:** This function merges passed data with existing values
          withHttpGetMixin(httpGet): { lifecycle+: { postStart+: { httpGet+: httpGet } } },
          // SleepAction describes a "sleep" action.
          withSleep(sleep): { lifecycle+: { postStart+: { sleep: sleep } } },
          // SleepAction describes a "sleep" action.
          //
          // **Note:** This function merges passed data with existing values
          withSleepMixin(sleep): { lifecycle+: { postStart+: { sleep+: sleep } } },
          // TCPSocketAction describes an action based on opening a socket
          withTcpSocket(tcpSocket): { lifecycle+: { postStart+: { tcpSocket: tcpSocket } } },
          // TCPSocketAction describes an action based on opening a socket
          //
          // **Note:** This function merges passed data with existing values
          withTcpSocketMixin(tcpSocket): { lifecycle+: { postStart+: { tcpSocket+: tcpSocket } } },
        },
        // LifecycleHandler defines a specific action that should be taken in a lifecycle hook. One and only one of the fields, except TCPSocket must be specified.
        preStop: {
          // ExecAction describes a "run in container" action.
          exec: {
            // Transforms each element using the function f.
            mapCommand(f): { lifecycle+: { preStop+: { exec+: { command: std.map(f, super.command) } } } },
            // Command is the command line to execute inside the container, the working directory for the command  is root ('/') in the container's filesystem. The command is simply exec'd, it is not run inside a shell, so traditional shell instructions ('|', etc) won't work. To use a shell, you need to explicitly call out to that shell. Exit status of 0 is treated as live/healthy and non-zero is unhealthy.
            withCommand(command): { lifecycle+: { preStop+: { exec+: { command: if std.isArray(v=command) then command else [command] } } } },
            // Command is the command line to execute inside the container, the working directory for the command  is root ('/') in the container's filesystem. The command is simply exec'd, it is not run inside a shell, so traditional shell instructions ('|', etc) won't work. To use a shell, you need to explicitly call out to that shell. Exit status of 0 is treated as live/healthy and non-zero is unhealthy.
            //
            // **Note:** This function appends passed data to existing values
            withCommandMixin(command): { lifecycle+: { preStop+: { exec+: { command+: if std.isArray(v=command) then command else [command] } } } },
          },
          // HTTPGetAction describes an action based on HTTP Get requests.
          httpGet: {
            // Helpers to construct a single item of `httpHeaders`.
            //
            // Custom headers to set in the request. HTTP allows repeated headers.
            httpHeaders: {
              // The header field name. This will be canonicalized upon output, so case-variant names will be understood as the same header.
              withName(name): { name: name },
              // The header field value
              withValue(value): { value: value },
            },
            // Transforms each element using the function f.
            mapHttpHeaders(f): { lifecycle+: { preStop+: { httpGet+: { httpHeaders: std.map(f, super.httpHeaders) } } } },
            // Transforms the element whose `name` matches using transformFunc.
            mapHttpHeadersByName(name, transformFunc): { lifecycle+: { preStop+: { httpGet+: { httpHeaders: [if c.name == name then transformFunc(c) else c for c in super.httpHeaders] } } } },
            // Host name to connect to, defaults to the pod IP. You probably want to set "Host" in httpHeaders instead.
            withHost(host): { lifecycle+: { preStop+: { httpGet+: { host: host } } } },
            // Custom headers to set in the request. HTTP allows repeated headers.
            withHttpHeaders(httpHeaders): { lifecycle+: { preStop+: { httpGet+: { httpHeaders: if std.isArray(v=httpHeaders) then httpHeaders else [httpHeaders] } } } },
            // Custom headers to set in the request. HTTP allows repeated headers.
            //
            // **Note:** This function appends passed data to existing values
            withHttpHeadersMixin(httpHeaders): { lifecycle+: { preStop+: { httpGet+: { httpHeaders+: if std.isArray(v=httpHeaders) then httpHeaders else [httpHeaders] } } } },
            // Path to access on the HTTP server.
            withPath(path): { lifecycle+: { preStop+: { httpGet+: { path: path } } } },
            withPort(port): { lifecycle+: { preStop+: { httpGet+: { port: port } } } },
            // Scheme to use for connecting to the host. Defaults to HTTP.
            withScheme(scheme): { lifecycle+: { preStop+: { httpGet+: { scheme: scheme } } } },
          },
          // SleepAction describes a "sleep" action.
          sleep: {
            // Seconds is the number of seconds to sleep.
            withSeconds(seconds): { lifecycle+: { preStop+: { sleep+: { seconds: seconds } } } },
          },
          // TCPSocketAction describes an action based on opening a socket
          tcpSocket: {
            // Optional: Host name to connect to, defaults to the pod IP.
            withHost(host): { lifecycle+: { preStop+: { tcpSocket+: { host: host } } } },
            withPort(port): { lifecycle+: { preStop+: { tcpSocket+: { port: port } } } },
          },
          // ExecAction describes a "run in container" action.
          withExec(exec): { lifecycle+: { preStop+: { exec: exec } } },
          // ExecAction describes a "run in container" action.
          //
          // **Note:** This function merges passed data with existing values
          withExecMixin(exec): { lifecycle+: { preStop+: { exec+: exec } } },
          // HTTPGetAction describes an action based on HTTP Get requests.
          withHttpGet(httpGet): { lifecycle+: { preStop+: { httpGet: httpGet } } },
          // HTTPGetAction describes an action based on HTTP Get requests.
          //
          // **Note:** This function merges passed data with existing values
          withHttpGetMixin(httpGet): { lifecycle+: { preStop+: { httpGet+: httpGet } } },
          // SleepAction describes a "sleep" action.
          withSleep(sleep): { lifecycle+: { preStop+: { sleep: sleep } } },
          // SleepAction describes a "sleep" action.
          //
          // **Note:** This function merges passed data with existing values
          withSleepMixin(sleep): { lifecycle+: { preStop+: { sleep+: sleep } } },
          // TCPSocketAction describes an action based on opening a socket
          withTcpSocket(tcpSocket): { lifecycle+: { preStop+: { tcpSocket: tcpSocket } } },
          // TCPSocketAction describes an action based on opening a socket
          //
          // **Note:** This function merges passed data with existing values
          withTcpSocketMixin(tcpSocket): { lifecycle+: { preStop+: { tcpSocket+: tcpSocket } } },
        },
        // LifecycleHandler defines a specific action that should be taken in a lifecycle hook. One and only one of the fields, except TCPSocket must be specified.
        withPostStart(postStart): { lifecycle+: { postStart: postStart } },
        // LifecycleHandler defines a specific action that should be taken in a lifecycle hook. One and only one of the fields, except TCPSocket must be specified.
        //
        // **Note:** This function merges passed data with existing values
        withPostStartMixin(postStart): { lifecycle+: { postStart+: postStart } },
        // LifecycleHandler defines a specific action that should be taken in a lifecycle hook. One and only one of the fields, except TCPSocket must be specified.
        withPreStop(preStop): { lifecycle+: { preStop: preStop } },
        // LifecycleHandler defines a specific action that should be taken in a lifecycle hook. One and only one of the fields, except TCPSocket must be specified.
        //
        // **Note:** This function merges passed data with existing values
        withPreStopMixin(preStop): { lifecycle+: { preStop+: preStop } },
        // StopSignal defines which signal will be sent to a container when it is being stopped. If not specified, the default is defined by the container runtime in use. StopSignal can only be set for Pods with a non-empty .spec.os.name
        withStopSignal(stopSignal): { lifecycle+: { stopSignal: stopSignal } },
      },
      // Probe describes a health check to be performed against a container to determine whether it is alive or ready to receive traffic.
      livenessProbe: {
        // ExecAction describes a "run in container" action.
        exec: {
          // Transforms each element using the function f.
          mapCommand(f): { livenessProbe+: { exec+: { command: std.map(f, super.command) } } },
          // Command is the command line to execute inside the container, the working directory for the command  is root ('/') in the container's filesystem. The command is simply exec'd, it is not run inside a shell, so traditional shell instructions ('|', etc) won't work. To use a shell, you need to explicitly call out to that shell. Exit status of 0 is treated as live/healthy and non-zero is unhealthy.
          withCommand(command): { livenessProbe+: { exec+: { command: if std.isArray(v=command) then command else [command] } } },
          // Command is the command line to execute inside the container, the working directory for the command  is root ('/') in the container's filesystem. The command is simply exec'd, it is not run inside a shell, so traditional shell instructions ('|', etc) won't work. To use a shell, you need to explicitly call out to that shell. Exit status of 0 is treated as live/healthy and non-zero is unhealthy.
          //
          // **Note:** This function appends passed data to existing values
          withCommandMixin(command): { livenessProbe+: { exec+: { command+: if std.isArray(v=command) then command else [command] } } },
        },
        // GRPCAction specifies an action involving a GRPC service.
        grpc: {
          // Port number of the gRPC service. Number must be in the range 1 to 65535.
          withPort(port): { livenessProbe+: { grpc+: { port: port } } },
          // Service is the name of the service to place in the gRPC HealthCheckRequest (see https://github.com/grpc/grpc/blob/master/doc/health-checking.md).
          //
          // If this is not specified, the default behavior is defined by gRPC.
          withService(service): { livenessProbe+: { grpc+: { service: service } } },
        },
        // HTTPGetAction describes an action based on HTTP Get requests.
        httpGet: {
          // Helpers to construct a single item of `httpHeaders`.
          //
          // Custom headers to set in the request. HTTP allows repeated headers.
          httpHeaders: {
            // The header field name. This will be canonicalized upon output, so case-variant names will be understood as the same header.
            withName(name): { name: name },
            // The header field value
            withValue(value): { value: value },
          },
          // Transforms each element using the function f.
          mapHttpHeaders(f): { livenessProbe+: { httpGet+: { httpHeaders: std.map(f, super.httpHeaders) } } },
          // Transforms the element whose `name` matches using transformFunc.
          mapHttpHeadersByName(name, transformFunc): { livenessProbe+: { httpGet+: { httpHeaders: [if c.name == name then transformFunc(c) else c for c in super.httpHeaders] } } },
          // Host name to connect to, defaults to the pod IP. You probably want to set "Host" in httpHeaders instead.
          withHost(host): { livenessProbe+: { httpGet+: { host: host } } },
          // Custom headers to set in the request. HTTP allows repeated headers.
          withHttpHeaders(httpHeaders): { livenessProbe+: { httpGet+: { httpHeaders: if std.isArray(v=httpHeaders) then httpHeaders else [httpHeaders] } } },
          // Custom headers to set in the request. HTTP allows repeated headers.
          //
          // **Note:** This function appends passed data to existing values
          withHttpHeadersMixin(httpHeaders): { livenessProbe+: { httpGet+: { httpHeaders+: if std.isArray(v=httpHeaders) then httpHeaders else [httpHeaders] } } },
          // Path to access on the HTTP server.
          withPath(path): { livenessProbe+: { httpGet+: { path: path } } },
          withPort(port): { livenessProbe+: { httpGet+: { port: port } } },
          // Scheme to use for connecting to the host. Defaults to HTTP.
          withScheme(scheme): { livenessProbe+: { httpGet+: { scheme: scheme } } },
        },
        // TCPSocketAction describes an action based on opening a socket
        tcpSocket: {
          // Optional: Host name to connect to, defaults to the pod IP.
          withHost(host): { livenessProbe+: { tcpSocket+: { host: host } } },
          withPort(port): { livenessProbe+: { tcpSocket+: { port: port } } },
        },
        // ExecAction describes a "run in container" action.
        withExec(exec): { livenessProbe+: { exec: exec } },
        // ExecAction describes a "run in container" action.
        //
        // **Note:** This function merges passed data with existing values
        withExecMixin(exec): { livenessProbe+: { exec+: exec } },
        // Minimum consecutive failures for the probe to be considered failed after having succeeded. Defaults to 3. Minimum value is 1.
        withFailureThreshold(failureThreshold): { livenessProbe+: { failureThreshold: failureThreshold } },
        // GRPCAction specifies an action involving a GRPC service.
        withGrpc(grpc): { livenessProbe+: { grpc: grpc } },
        // GRPCAction specifies an action involving a GRPC service.
        //
        // **Note:** This function merges passed data with existing values
        withGrpcMixin(grpc): { livenessProbe+: { grpc+: grpc } },
        // HTTPGetAction describes an action based on HTTP Get requests.
        withHttpGet(httpGet): { livenessProbe+: { httpGet: httpGet } },
        // HTTPGetAction describes an action based on HTTP Get requests.
        //
        // **Note:** This function merges passed data with existing values
        withHttpGetMixin(httpGet): { livenessProbe+: { httpGet+: httpGet } },
        // Number of seconds after the container has started before liveness probes are initiated. More info: https://kubernetes.io/docs/concepts/workloads/pods/pod-lifecycle#container-probes
        withInitialDelaySeconds(initialDelaySeconds): { livenessProbe+: { initialDelaySeconds: initialDelaySeconds } },
        // How often (in seconds) to perform the probe. Default to 10 seconds. Minimum value is 1.
        withPeriodSeconds(periodSeconds): { livenessProbe+: { periodSeconds: periodSeconds } },
        // Minimum consecutive successes for the probe to be considered successful after having failed. Defaults to 1. Must be 1 for liveness and startup. Minimum value is 1.
        withSuccessThreshold(successThreshold): { livenessProbe+: { successThreshold: successThreshold } },
        // TCPSocketAction describes an action based on opening a socket
        withTcpSocket(tcpSocket): { livenessProbe+: { tcpSocket: tcpSocket } },
        // TCPSocketAction describes an action based on opening a socket
        //
        // **Note:** This function merges passed data with existing values
        withTcpSocketMixin(tcpSocket): { livenessProbe+: { tcpSocket+: tcpSocket } },
        // Optional duration in seconds the pod needs to terminate gracefully upon probe failure. The grace period is the duration in seconds after the processes running in the pod are sent a termination signal and the time when the processes are forcibly halted with a kill signal. Set this value longer than the expected cleanup time for your process. If this value is nil, the pod's terminationGracePeriodSeconds will be used. Otherwise, this value overrides the value provided by the pod spec. Value must be non-negative integer. The value zero indicates stop immediately via the kill signal (no opportunity to shut down). This is a beta field and requires enabling ProbeTerminationGracePeriod feature gate. Minimum value is 1. spec.terminationGracePeriodSeconds is used if unset.
        withTerminationGracePeriodSeconds(terminationGracePeriodSeconds): { livenessProbe+: { terminationGracePeriodSeconds: terminationGracePeriodSeconds } },
        // Number of seconds after which the probe times out. Defaults to 1 second. Minimum value is 1. More info: https://kubernetes.io/docs/concepts/workloads/pods/pod-lifecycle#container-probes
        withTimeoutSeconds(timeoutSeconds): { livenessProbe+: { timeoutSeconds: timeoutSeconds } },
      },
      // Transforms each element using the function f.
      mapArgs(f): { args: std.map(f, super.args) },
      // Transforms each element using the function f.
      mapCommand(f): { command: std.map(f, super.command) },
      // Transforms each element using the function f.
      mapEnv(f): { env: std.map(f, super.env) },
      // Transforms the element whose `name` matches using transformFunc.
      mapEnvByName(name, transformFunc): { env: [if c.name == name then transformFunc(c) else c for c in super.env] },
      // Transforms each element using the function f.
      mapEnvFrom(f): { envFrom: std.map(f, super.envFrom) },
      // Transforms each element using the function f.
      mapPorts(f): { ports: std.map(f, super.ports) },
      // Transforms the element whose `name` matches using transformFunc.
      mapPortsByName(name, transformFunc): { ports: [if c.name == name then transformFunc(c) else c for c in super.ports] },
      // Transforms each element using the function f.
      mapResizePolicy(f): { resizePolicy: std.map(f, super.resizePolicy) },
      // Transforms each element using the function f.
      mapVolumeDevices(f): { volumeDevices: std.map(f, super.volumeDevices) },
      // Transforms the element whose `name` matches using transformFunc.
      mapVolumeDevicesByName(name, transformFunc): { volumeDevices: [if c.name == name then transformFunc(c) else c for c in super.volumeDevices] },
      // Transforms each element using the function f.
      mapVolumeMounts(f): { volumeMounts: std.map(f, super.volumeMounts) },
      // Transforms the element whose `name` matches using transformFunc.
      mapVolumeMountsByName(name, transformFunc): { volumeMounts: [if c.name == name then transformFunc(c) else c for c in super.volumeMounts] },
      // Helpers to construct a single item of `ports`.
      //
      // List of ports to expose from the container. Not specifying a port here DOES NOT prevent that port from being exposed. Any port which is listening on the default "0.0.0.0" address inside a container will be accessible from the network. Modifying this array with strategic merge patch may corrupt the data. For more information See https://github.com/kubernetes/kubernetes/issues/108255. Cannot be updated.
      ports: {
        // Number of port to expose on the pod's IP address. This must be a valid port number, 0 < x < 65536.
        withContainerPort(containerPort): { containerPort: containerPort },
        // What host IP to bind the external port to.
        withHostIP(hostIP): { hostIP: hostIP },
        // Number of port to expose on the host. If specified, this must be a valid port number, 0 < x < 65536. If HostNetwork is specified, this must match ContainerPort. Most containers do not need this.
        withHostPort(hostPort): { hostPort: hostPort },
        // If specified, this must be an IANA_SVC_NAME and unique within the pod. Each named port in a pod must have a unique name. Name for the port that can be referred to by services.
        withName(name): { name: name },
        // Protocol for port. Must be UDP, TCP, or SCTP. Defaults to "TCP".
        withProtocol(protocol): { protocol: protocol },
      },
      // Probe describes a health check to be performed against a container to determine whether it is alive or ready to receive traffic.
      readinessProbe: {
        // ExecAction describes a "run in container" action.
        exec: {
          // Transforms each element using the function f.
          mapCommand(f): { readinessProbe+: { exec+: { command: std.map(f, super.command) } } },
          // Command is the command line to execute inside the container, the working directory for the command  is root ('/') in the container's filesystem. The command is simply exec'd, it is not run inside a shell, so traditional shell instructions ('|', etc) won't work. To use a shell, you need to explicitly call out to that shell. Exit status of 0 is treated as live/healthy and non-zero is unhealthy.
          withCommand(command): { readinessProbe+: { exec+: { command: if std.isArray(v=command) then command else [command] } } },
          // Command is the command line to execute inside the container, the working directory for the command  is root ('/') in the container's filesystem. The command is simply exec'd, it is not run inside a shell, so traditional shell instructions ('|', etc) won't work. To use a shell, you need to explicitly call out to that shell. Exit status of 0 is treated as live/healthy and non-zero is unhealthy.
          //
          // **Note:** This function appends passed data to existing values
          withCommandMixin(command): { readinessProbe+: { exec+: { command+: if std.isArray(v=command) then command else [command] } } },
        },
        // GRPCAction specifies an action involving a GRPC service.
        grpc: {
          // Port number of the gRPC service. Number must be in the range 1 to 65535.
          withPort(port): { readinessProbe+: { grpc+: { port: port } } },
          // Service is the name of the service to place in the gRPC HealthCheckRequest (see https://github.com/grpc/grpc/blob/master/doc/health-checking.md).
          //
          // If this is not specified, the default behavior is defined by gRPC.
          withService(service): { readinessProbe+: { grpc+: { service: service } } },
        },
        // HTTPGetAction describes an action based on HTTP Get requests.
        httpGet: {
          // Helpers to construct a single item of `httpHeaders`.
          //
          // Custom headers to set in the request. HTTP allows repeated headers.
          httpHeaders: {
            // The header field name. This will be canonicalized upon output, so case-variant names will be understood as the same header.
            withName(name): { name: name },
            // The header field value
            withValue(value): { value: value },
          },
          // Transforms each element using the function f.
          mapHttpHeaders(f): { readinessProbe+: { httpGet+: { httpHeaders: std.map(f, super.httpHeaders) } } },
          // Transforms the element whose `name` matches using transformFunc.
          mapHttpHeadersByName(name, transformFunc): { readinessProbe+: { httpGet+: { httpHeaders: [if c.name == name then transformFunc(c) else c for c in super.httpHeaders] } } },
          // Host name to connect to, defaults to the pod IP. You probably want to set "Host" in httpHeaders instead.
          withHost(host): { readinessProbe+: { httpGet+: { host: host } } },
          // Custom headers to set in the request. HTTP allows repeated headers.
          withHttpHeaders(httpHeaders): { readinessProbe+: { httpGet+: { httpHeaders: if std.isArray(v=httpHeaders) then httpHeaders else [httpHeaders] } } },
          // Custom headers to set in the request. HTTP allows repeated headers.
          //
          // **Note:** This function appends passed data to existing values
          withHttpHeadersMixin(httpHeaders): { readinessProbe+: { httpGet+: { httpHeaders+: if std.isArray(v=httpHeaders) then httpHeaders else [httpHeaders] } } },
          // Path to access on the HTTP server.
          withPath(path): { readinessProbe+: { httpGet+: { path: path } } },
          withPort(port): { readinessProbe+: { httpGet+: { port: port } } },
          // Scheme to use for connecting to the host. Defaults to HTTP.
          withScheme(scheme): { readinessProbe+: { httpGet+: { scheme: scheme } } },
        },
        // TCPSocketAction describes an action based on opening a socket
        tcpSocket: {
          // Optional: Host name to connect to, defaults to the pod IP.
          withHost(host): { readinessProbe+: { tcpSocket+: { host: host } } },
          withPort(port): { readinessProbe+: { tcpSocket+: { port: port } } },
        },
        // ExecAction describes a "run in container" action.
        withExec(exec): { readinessProbe+: { exec: exec } },
        // ExecAction describes a "run in container" action.
        //
        // **Note:** This function merges passed data with existing values
        withExecMixin(exec): { readinessProbe+: { exec+: exec } },
        // Minimum consecutive failures for the probe to be considered failed after having succeeded. Defaults to 3. Minimum value is 1.
        withFailureThreshold(failureThreshold): { readinessProbe+: { failureThreshold: failureThreshold } },
        // GRPCAction specifies an action involving a GRPC service.
        withGrpc(grpc): { readinessProbe+: { grpc: grpc } },
        // GRPCAction specifies an action involving a GRPC service.
        //
        // **Note:** This function merges passed data with existing values
        withGrpcMixin(grpc): { readinessProbe+: { grpc+: grpc } },
        // HTTPGetAction describes an action based on HTTP Get requests.
        withHttpGet(httpGet): { readinessProbe+: { httpGet: httpGet } },
        // HTTPGetAction describes an action based on HTTP Get requests.
        //
        // **Note:** This function merges passed data with existing values
        withHttpGetMixin(httpGet): { readinessProbe+: { httpGet+: httpGet } },
        // Number of seconds after the container has started before liveness probes are initiated. More info: https://kubernetes.io/docs/concepts/workloads/pods/pod-lifecycle#container-probes
        withInitialDelaySeconds(initialDelaySeconds): { readinessProbe+: { initialDelaySeconds: initialDelaySeconds } },
        // How often (in seconds) to perform the probe. Default to 10 seconds. Minimum value is 1.
        withPeriodSeconds(periodSeconds): { readinessProbe+: { periodSeconds: periodSeconds } },
        // Minimum consecutive successes for the probe to be considered successful after having failed. Defaults to 1. Must be 1 for liveness and startup. Minimum value is 1.
        withSuccessThreshold(successThreshold): { readinessProbe+: { successThreshold: successThreshold } },
        // TCPSocketAction describes an action based on opening a socket
        withTcpSocket(tcpSocket): { readinessProbe+: { tcpSocket: tcpSocket } },
        // TCPSocketAction describes an action based on opening a socket
        //
        // **Note:** This function merges passed data with existing values
        withTcpSocketMixin(tcpSocket): { readinessProbe+: { tcpSocket+: tcpSocket } },
        // Optional duration in seconds the pod needs to terminate gracefully upon probe failure. The grace period is the duration in seconds after the processes running in the pod are sent a termination signal and the time when the processes are forcibly halted with a kill signal. Set this value longer than the expected cleanup time for your process. If this value is nil, the pod's terminationGracePeriodSeconds will be used. Otherwise, this value overrides the value provided by the pod spec. Value must be non-negative integer. The value zero indicates stop immediately via the kill signal (no opportunity to shut down). This is a beta field and requires enabling ProbeTerminationGracePeriod feature gate. Minimum value is 1. spec.terminationGracePeriodSeconds is used if unset.
        withTerminationGracePeriodSeconds(terminationGracePeriodSeconds): { readinessProbe+: { terminationGracePeriodSeconds: terminationGracePeriodSeconds } },
        // Number of seconds after which the probe times out. Defaults to 1 second. Minimum value is 1. More info: https://kubernetes.io/docs/concepts/workloads/pods/pod-lifecycle#container-probes
        withTimeoutSeconds(timeoutSeconds): { readinessProbe+: { timeoutSeconds: timeoutSeconds } },
      },
      // Helpers to construct a single item of `resizePolicy`.
      //
      // Resources resize policy for the container.
      resizePolicy: {
        // Name of the resource to which this resource resize policy applies. Supported values: cpu, memory.
        withResourceName(resourceName): { resourceName: resourceName },
        // Restart policy to apply when specified resource is resized. If not specified, it defaults to NotRequired.
        withRestartPolicy(restartPolicy): { restartPolicy: restartPolicy },
      },
      // ResourceRequirements describes the compute resource requirements.
      resources: {
        // Helpers to construct a single item of `claims`.
        //
        // Claims lists the names of resources, defined in spec.resourceClaims, that are used by this container.
        //
        // This is an alpha field and requires enabling the DynamicResourceAllocation feature gate.
        //
        // This field is immutable. It can only be set for containers.
        claims: {
          // Name must match the name of one entry in pod.spec.resourceClaims of the Pod where this field is used. It makes that resource available inside a container.
          withName(name): { name: name },
          // Request is the name chosen for a request in the referenced claim. If empty, everything from the claim is made available, otherwise only the result of this request.
          withRequest(request): { request: request },
        },
        // Transforms each element using the function f.
        mapClaims(f): { resources+: { claims: std.map(f, super.claims) } },
        // Transforms the element whose `name` matches using transformFunc.
        mapClaimsByName(name, transformFunc): { resources+: { claims: [if c.name == name then transformFunc(c) else c for c in super.claims] } },
        // Claims lists the names of resources, defined in spec.resourceClaims, that are used by this container.
        //
        // This is an alpha field and requires enabling the DynamicResourceAllocation feature gate.
        //
        // This field is immutable. It can only be set for containers.
        withClaims(claims): { resources+: { claims: if std.isArray(v=claims) then claims else [claims] } },
        // Claims lists the names of resources, defined in spec.resourceClaims, that are used by this container.
        //
        // This is an alpha field and requires enabling the DynamicResourceAllocation feature gate.
        //
        // This field is immutable. It can only be set for containers.
        //
        // **Note:** This function appends passed data to existing values
        withClaimsMixin(claims): { resources+: { claims+: if std.isArray(v=claims) then claims else [claims] } },
        // Limits describes the maximum amount of compute resources allowed. More info: https://kubernetes.io/docs/concepts/configuration/manage-resources-containers/
        withLimits(limits): { resources+: { limits: limits } },
        // Limits describes the maximum amount of compute resources allowed. More info: https://kubernetes.io/docs/concepts/configuration/manage-resources-containers/
        //
        // **Note:** This function merges passed data with existing values
        withLimitsMixin(limits): { resources+: { limits+: limits } },
        // Requests describes the minimum amount of compute resources required. If Requests is omitted for a container, it defaults to Limits if that is explicitly specified, otherwise to an implementation-defined value. Requests cannot exceed Limits. More info: https://kubernetes.io/docs/concepts/configuration/manage-resources-containers/
        withRequests(requests): { resources+: { requests: requests } },
        // Requests describes the minimum amount of compute resources required. If Requests is omitted for a container, it defaults to Limits if that is explicitly specified, otherwise to an implementation-defined value. Requests cannot exceed Limits. More info: https://kubernetes.io/docs/concepts/configuration/manage-resources-containers/
        //
        // **Note:** This function merges passed data with existing values
        withRequestsMixin(requests): { resources+: { requests+: requests } },
      },
      // SecurityContext holds security configuration that will be applied to a container. Some fields are present in both SecurityContext and PodSecurityContext.  When both are set, the values in SecurityContext take precedence.
      securityContext: {
        // AppArmorProfile defines a pod or container's AppArmor settings.
        appArmorProfile: {
          // localhostProfile indicates a profile loaded on the node that should be used. The profile must be preconfigured on the node to work. Must match the loaded name of the profile. Must be set if and only if type is "Localhost".
          withLocalhostProfile(localhostProfile): { securityContext+: { appArmorProfile+: { localhostProfile: localhostProfile } } },
          // type indicates which kind of AppArmor profile will be applied. Valid options are:
          //   Localhost - a profile pre-loaded on the node.
          //   RuntimeDefault - the container runtime's default profile.
          //   Unconfined - no AppArmor enforcement.
          withType(type): { securityContext+: { appArmorProfile+: { type: type } } },
        },
        // Adds and removes POSIX capabilities from running containers.
        capabilities: {
          // Transforms each element using the function f.
          mapAdd(f): { securityContext+: { capabilities+: { add: std.map(f, super.add) } } },
          // Transforms each element using the function f.
          mapDrop(f): { securityContext+: { capabilities+: { drop: std.map(f, super.drop) } } },
          // Added capabilities
          withAdd(add): { securityContext+: { capabilities+: { add: if std.isArray(v=add) then add else [add] } } },
          // Added capabilities
          //
          // **Note:** This function appends passed data to existing values
          withAddMixin(add): { securityContext+: { capabilities+: { add+: if std.isArray(v=add) then add else [add] } } },
          // Removed capabilities
          withDrop(drop): { securityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } },
          // Removed capabilities
          //
          // **Note:** This function appends passed data to existing values
          withDropMixin(drop): { securityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } },
        },
        // SELinuxOptions are the labels to be applied to the container
        seLinuxOptions: {
          // Level is SELinux level label that applies to the container.
          withLevel(level): { securityContext+: { seLinuxOptions+: { level: level } } },
          // Role is a SELinux role label that applies to the container.
          withRole(role): { securityContext+: { seLinuxOptions+: { role: role } } },
          // Type is a SELinux type label that applies to the container.
          withType(type): { securityContext+: { seLinuxOptions+: { type: type } } },
          // User is a SELinux user label that applies to the container.
          withUser(user): { securityContext+: { seLinuxOptions+: { user: user } } },
        },
        // SeccompProfile defines a pod/container's seccomp profile settings. Only one profile source may be set.
        seccompProfile: {
          // localhostProfile indicates a profile defined in a file on the node should be used. The profile must be preconfigured on the node to work. Must be a descending path, relative to the kubelet's configured seccomp profile location. Must be set if type is "Localhost". Must NOT be set for any other type.
          withLocalhostProfile(localhostProfile): { securityContext+: { seccompProfile+: { localhostProfile: localhostProfile } } },
          // type indicates which kind of seccomp profile will be applied. Valid options are:
          //
          // Localhost - a profile defined in a file on the node should be used. RuntimeDefault - the container runtime default profile should be used. Unconfined - no profile should be applied.
          withType(type): { securityContext+: { seccompProfile+: { type: type } } },
        },
        // WindowsSecurityContextOptions contain Windows-specific options and credentials.
        windowsOptions: {
          // GMSACredentialSpec is where the GMSA admission webhook (https://github.com/kubernetes-sigs/windows-gmsa) inlines the contents of the GMSA credential spec named by the GMSACredentialSpecName field.
          withGmsaCredentialSpec(gmsaCredentialSpec): { securityContext+: { windowsOptions+: { gmsaCredentialSpec: gmsaCredentialSpec } } },
          // GMSACredentialSpecName is the name of the GMSA credential spec to use.
          withGmsaCredentialSpecName(gmsaCredentialSpecName): { securityContext+: { windowsOptions+: { gmsaCredentialSpecName: gmsaCredentialSpecName } } },
          // HostProcess determines if a container should be run as a 'Host Process' container. All of a Pod's containers must have the same effective HostProcess value (it is not allowed to have a mix of HostProcess containers and non-HostProcess containers). In addition, if HostProcess is true then HostNetwork must also be set to true.
          withHostProcess(hostProcess): { securityContext+: { windowsOptions+: { hostProcess: hostProcess } } },
          // The UserName in Windows to run the entrypoint of the container process. Defaults to the user specified in image metadata if unspecified. May also be set in PodSecurityContext. If set in both SecurityContext and PodSecurityContext, the value specified in SecurityContext takes precedence.
          withRunAsUserName(runAsUserName): { securityContext+: { windowsOptions+: { runAsUserName: runAsUserName } } },
        },
        // AllowPrivilegeEscalation controls whether a process can gain more privileges than its parent process. This bool directly controls if the no_new_privs flag will be set on the container process. AllowPrivilegeEscalation is true always when the container is: 1) run as Privileged 2) has CAP_SYS_ADMIN Note that this field cannot be set when spec.os.name is windows.
        withAllowPrivilegeEscalation(allowPrivilegeEscalation): { securityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } },
        // AppArmorProfile defines a pod or container's AppArmor settings.
        withAppArmorProfile(appArmorProfile): { securityContext+: { appArmorProfile: appArmorProfile } },
        // AppArmorProfile defines a pod or container's AppArmor settings.
        //
        // **Note:** This function merges passed data with existing values
        withAppArmorProfileMixin(appArmorProfile): { securityContext+: { appArmorProfile+: appArmorProfile } },
        // Adds and removes POSIX capabilities from running containers.
        withCapabilities(capabilities): { securityContext+: { capabilities: capabilities } },
        // Adds and removes POSIX capabilities from running containers.
        //
        // **Note:** This function merges passed data with existing values
        withCapabilitiesMixin(capabilities): { securityContext+: { capabilities+: capabilities } },
        // Run container in privileged mode. Processes in privileged containers are essentially equivalent to root on the host. Defaults to false. Note that this field cannot be set when spec.os.name is windows.
        withPrivileged(privileged): { securityContext+: { privileged: privileged } },
        // procMount denotes the type of proc mount to use for the containers. The default value is Default which uses the container runtime defaults for readonly paths and masked paths. This requires the ProcMountType feature flag to be enabled. Note that this field cannot be set when spec.os.name is windows.
        withProcMount(procMount): { securityContext+: { procMount: procMount } },
        // Whether this container has a read-only root filesystem. Default is false. Note that this field cannot be set when spec.os.name is windows.
        withReadOnlyRootFilesystem(readOnlyRootFilesystem): { securityContext+: { readOnlyRootFilesystem: readOnlyRootFilesystem } },
        // The GID to run the entrypoint of the container process. Uses runtime default if unset. May also be set in PodSecurityContext.  If set in both SecurityContext and PodSecurityContext, the value specified in SecurityContext takes precedence. Note that this field cannot be set when spec.os.name is windows.
        withRunAsGroup(runAsGroup): { securityContext+: { runAsGroup: runAsGroup } },
        // Indicates that the container must run as a non-root user. If true, the Kubelet will validate the image at runtime to ensure that it does not run as UID 0 (root) and fail to start the container if it does. If unset or false, no such validation will be performed. May also be set in PodSecurityContext.  If set in both SecurityContext and PodSecurityContext, the value specified in SecurityContext takes precedence.
        withRunAsNonRoot(runAsNonRoot): { securityContext+: { runAsNonRoot: runAsNonRoot } },
        // The UID to run the entrypoint of the container process. Defaults to user specified in image metadata if unspecified. May also be set in PodSecurityContext.  If set in both SecurityContext and PodSecurityContext, the value specified in SecurityContext takes precedence. Note that this field cannot be set when spec.os.name is windows.
        withRunAsUser(runAsUser): { securityContext+: { runAsUser: runAsUser } },
        // SELinuxOptions are the labels to be applied to the container
        withSeLinuxOptions(seLinuxOptions): { securityContext+: { seLinuxOptions: seLinuxOptions } },
        // SELinuxOptions are the labels to be applied to the container
        //
        // **Note:** This function merges passed data with existing values
        withSeLinuxOptionsMixin(seLinuxOptions): { securityContext+: { seLinuxOptions+: seLinuxOptions } },
        // SeccompProfile defines a pod/container's seccomp profile settings. Only one profile source may be set.
        withSeccompProfile(seccompProfile): { securityContext+: { seccompProfile: seccompProfile } },
        // SeccompProfile defines a pod/container's seccomp profile settings. Only one profile source may be set.
        //
        // **Note:** This function merges passed data with existing values
        withSeccompProfileMixin(seccompProfile): { securityContext+: { seccompProfile+: seccompProfile } },
        // WindowsSecurityContextOptions contain Windows-specific options and credentials.
        withWindowsOptions(windowsOptions): { securityContext+: { windowsOptions: windowsOptions } },
        // WindowsSecurityContextOptions contain Windows-specific options and credentials.
        //
        // **Note:** This function merges passed data with existing values
        withWindowsOptionsMixin(windowsOptions): { securityContext+: { windowsOptions+: windowsOptions } },
      },
      // Probe describes a health check to be performed against a container to determine whether it is alive or ready to receive traffic.
      startupProbe: {
        // ExecAction describes a "run in container" action.
        exec: {
          // Transforms each element using the function f.
          mapCommand(f): { startupProbe+: { exec+: { command: std.map(f, super.command) } } },
          // Command is the command line to execute inside the container, the working directory for the command  is root ('/') in the container's filesystem. The command is simply exec'd, it is not run inside a shell, so traditional shell instructions ('|', etc) won't work. To use a shell, you need to explicitly call out to that shell. Exit status of 0 is treated as live/healthy and non-zero is unhealthy.
          withCommand(command): { startupProbe+: { exec+: { command: if std.isArray(v=command) then command else [command] } } },
          // Command is the command line to execute inside the container, the working directory for the command  is root ('/') in the container's filesystem. The command is simply exec'd, it is not run inside a shell, so traditional shell instructions ('|', etc) won't work. To use a shell, you need to explicitly call out to that shell. Exit status of 0 is treated as live/healthy and non-zero is unhealthy.
          //
          // **Note:** This function appends passed data to existing values
          withCommandMixin(command): { startupProbe+: { exec+: { command+: if std.isArray(v=command) then command else [command] } } },
        },
        // GRPCAction specifies an action involving a GRPC service.
        grpc: {
          // Port number of the gRPC service. Number must be in the range 1 to 65535.
          withPort(port): { startupProbe+: { grpc+: { port: port } } },
          // Service is the name of the service to place in the gRPC HealthCheckRequest (see https://github.com/grpc/grpc/blob/master/doc/health-checking.md).
          //
          // If this is not specified, the default behavior is defined by gRPC.
          withService(service): { startupProbe+: { grpc+: { service: service } } },
        },
        // HTTPGetAction describes an action based on HTTP Get requests.
        httpGet: {
          // Helpers to construct a single item of `httpHeaders`.
          //
          // Custom headers to set in the request. HTTP allows repeated headers.
          httpHeaders: {
            // The header field name. This will be canonicalized upon output, so case-variant names will be understood as the same header.
            withName(name): { name: name },
            // The header field value
            withValue(value): { value: value },
          },
          // Transforms each element using the function f.
          mapHttpHeaders(f): { startupProbe+: { httpGet+: { httpHeaders: std.map(f, super.httpHeaders) } } },
          // Transforms the element whose `name` matches using transformFunc.
          mapHttpHeadersByName(name, transformFunc): { startupProbe+: { httpGet+: { httpHeaders: [if c.name == name then transformFunc(c) else c for c in super.httpHeaders] } } },
          // Host name to connect to, defaults to the pod IP. You probably want to set "Host" in httpHeaders instead.
          withHost(host): { startupProbe+: { httpGet+: { host: host } } },
          // Custom headers to set in the request. HTTP allows repeated headers.
          withHttpHeaders(httpHeaders): { startupProbe+: { httpGet+: { httpHeaders: if std.isArray(v=httpHeaders) then httpHeaders else [httpHeaders] } } },
          // Custom headers to set in the request. HTTP allows repeated headers.
          //
          // **Note:** This function appends passed data to existing values
          withHttpHeadersMixin(httpHeaders): { startupProbe+: { httpGet+: { httpHeaders+: if std.isArray(v=httpHeaders) then httpHeaders else [httpHeaders] } } },
          // Path to access on the HTTP server.
          withPath(path): { startupProbe+: { httpGet+: { path: path } } },
          withPort(port): { startupProbe+: { httpGet+: { port: port } } },
          // Scheme to use for connecting to the host. Defaults to HTTP.
          withScheme(scheme): { startupProbe+: { httpGet+: { scheme: scheme } } },
        },
        // TCPSocketAction describes an action based on opening a socket
        tcpSocket: {
          // Optional: Host name to connect to, defaults to the pod IP.
          withHost(host): { startupProbe+: { tcpSocket+: { host: host } } },
          withPort(port): { startupProbe+: { tcpSocket+: { port: port } } },
        },
        // ExecAction describes a "run in container" action.
        withExec(exec): { startupProbe+: { exec: exec } },
        // ExecAction describes a "run in container" action.
        //
        // **Note:** This function merges passed data with existing values
        withExecMixin(exec): { startupProbe+: { exec+: exec } },
        // Minimum consecutive failures for the probe to be considered failed after having succeeded. Defaults to 3. Minimum value is 1.
        withFailureThreshold(failureThreshold): { startupProbe+: { failureThreshold: failureThreshold } },
        // GRPCAction specifies an action involving a GRPC service.
        withGrpc(grpc): { startupProbe+: { grpc: grpc } },
        // GRPCAction specifies an action involving a GRPC service.
        //
        // **Note:** This function merges passed data with existing values
        withGrpcMixin(grpc): { startupProbe+: { grpc+: grpc } },
        // HTTPGetAction describes an action based on HTTP Get requests.
        withHttpGet(httpGet): { startupProbe+: { httpGet: httpGet } },
        // HTTPGetAction describes an action based on HTTP Get requests.
        //
        // **Note:** This function merges passed data with existing values
        withHttpGetMixin(httpGet): { startupProbe+: { httpGet+: httpGet } },
        // Number of seconds after the container has started before liveness probes are initiated. More info: https://kubernetes.io/docs/concepts/workloads/pods/pod-lifecycle#container-probes
        withInitialDelaySeconds(initialDelaySeconds): { startupProbe+: { initialDelaySeconds: initialDelaySeconds } },
        // How often (in seconds) to perform the probe. Default to 10 seconds. Minimum value is 1.
        withPeriodSeconds(periodSeconds): { startupProbe+: { periodSeconds: periodSeconds } },
        // Minimum consecutive successes for the probe to be considered successful after having failed. Defaults to 1. Must be 1 for liveness and startup. Minimum value is 1.
        withSuccessThreshold(successThreshold): { startupProbe+: { successThreshold: successThreshold } },
        // TCPSocketAction describes an action based on opening a socket
        withTcpSocket(tcpSocket): { startupProbe+: { tcpSocket: tcpSocket } },
        // TCPSocketAction describes an action based on opening a socket
        //
        // **Note:** This function merges passed data with existing values
        withTcpSocketMixin(tcpSocket): { startupProbe+: { tcpSocket+: tcpSocket } },
        // Optional duration in seconds the pod needs to terminate gracefully upon probe failure. The grace period is the duration in seconds after the processes running in the pod are sent a termination signal and the time when the processes are forcibly halted with a kill signal. Set this value longer than the expected cleanup time for your process. If this value is nil, the pod's terminationGracePeriodSeconds will be used. Otherwise, this value overrides the value provided by the pod spec. Value must be non-negative integer. The value zero indicates stop immediately via the kill signal (no opportunity to shut down). This is a beta field and requires enabling ProbeTerminationGracePeriod feature gate. Minimum value is 1. spec.terminationGracePeriodSeconds is used if unset.
        withTerminationGracePeriodSeconds(terminationGracePeriodSeconds): { startupProbe+: { terminationGracePeriodSeconds: terminationGracePeriodSeconds } },
        // Number of seconds after which the probe times out. Defaults to 1 second. Minimum value is 1. More info: https://kubernetes.io/docs/concepts/workloads/pods/pod-lifecycle#container-probes
        withTimeoutSeconds(timeoutSeconds): { startupProbe+: { timeoutSeconds: timeoutSeconds } },
      },
      // Helpers to construct a single item of `volumeDevices`.
      //
      // volumeDevices is the list of block devices to be used by the container.
      volumeDevices: {
        // devicePath is the path inside of the container that the device will be mapped to.
        withDevicePath(devicePath): { devicePath: devicePath },
        // name must match the name of a persistentVolumeClaim in the pod
        withName(name): { name: name },
      },
      // Helpers to construct a single item of `volumeMounts`.
      //
      // Pod volumes to mount into the container's filesystem. Cannot be updated.
      volumeMounts: {
        // Path within the container at which the volume should be mounted.  Must not contain ':'.
        withMountPath(mountPath): { mountPath: mountPath },
        // mountPropagation determines how mounts are propagated from the host to container and the other way around. When not set, MountPropagationNone is used. This field is beta in 1.10. When RecursiveReadOnly is set to IfPossible or to Enabled, MountPropagation must be None or unspecified (which defaults to None).
        withMountPropagation(mountPropagation): { mountPropagation: mountPropagation },
        // This must match the Name of a Volume.
        withName(name): { name: name },
        // Mounted read-only if true, read-write otherwise (false or unspecified). Defaults to false.
        withReadOnly(readOnly): { readOnly: readOnly },
        // RecursiveReadOnly specifies whether read-only mounts should be handled recursively.
        //
        // If ReadOnly is false, this field has no meaning and must be unspecified.
        //
        // If ReadOnly is true, and this field is set to Disabled, the mount is not made recursively read-only.  If this field is set to IfPossible, the mount is made recursively read-only, if it is supported by the container runtime.  If this field is set to Enabled, the mount is made recursively read-only if it is supported by the container runtime, otherwise the pod will not be started and an error will be generated to indicate the reason.
        //
        // If this field is set to IfPossible or Enabled, MountPropagation must be set to None (or be unspecified, which defaults to None).
        //
        // If this field is not specified, it is treated as an equivalent of Disabled.
        withRecursiveReadOnly(recursiveReadOnly): { recursiveReadOnly: recursiveReadOnly },
        // Path within the volume from which the container's volume should be mounted. Defaults to "" (volume's root).
        withSubPath(subPath): { subPath: subPath },
        // Expanded path within the volume from which the container's volume should be mounted. Behaves similarly to SubPath but environment variable references $(VAR_NAME) are expanded using the container's environment. Defaults to "" (volume's root). SubPathExpr and SubPath are mutually exclusive.
        withSubPathExpr(subPathExpr): { subPathExpr: subPathExpr },
      },
      // Arguments to the entrypoint. The container image's CMD is used if this is not provided. Variable references $(VAR_NAME) are expanded using the container's environment. If a variable cannot be resolved, the reference in the input string will be unchanged. Double $$ are reduced to a single $, which allows for escaping the $(VAR_NAME) syntax: i.e. "$$(VAR_NAME)" will produce the string literal "$(VAR_NAME)". Escaped references will never be expanded, regardless of whether the variable exists or not. Cannot be updated. More info: https://kubernetes.io/docs/tasks/inject-data-application/define-command-argument-container/#running-a-command-in-a-shell
      withArgs(args): { args: if std.isArray(v=args) then args else [args] },
      // Arguments to the entrypoint. The container image's CMD is used if this is not provided. Variable references $(VAR_NAME) are expanded using the container's environment. If a variable cannot be resolved, the reference in the input string will be unchanged. Double $$ are reduced to a single $, which allows for escaping the $(VAR_NAME) syntax: i.e. "$$(VAR_NAME)" will produce the string literal "$(VAR_NAME)". Escaped references will never be expanded, regardless of whether the variable exists or not. Cannot be updated. More info: https://kubernetes.io/docs/tasks/inject-data-application/define-command-argument-container/#running-a-command-in-a-shell
      //
      // **Note:** This function appends passed data to existing values
      withArgsMixin(args): { args+: if std.isArray(v=args) then args else [args] },
      // Entrypoint array. Not executed within a shell. The container image's ENTRYPOINT is used if this is not provided. Variable references $(VAR_NAME) are expanded using the container's environment. If a variable cannot be resolved, the reference in the input string will be unchanged. Double $$ are reduced to a single $, which allows for escaping the $(VAR_NAME) syntax: i.e. "$$(VAR_NAME)" will produce the string literal "$(VAR_NAME)". Escaped references will never be expanded, regardless of whether the variable exists or not. Cannot be updated. More info: https://kubernetes.io/docs/tasks/inject-data-application/define-command-argument-container/#running-a-command-in-a-shell
      withCommand(command): { command: if std.isArray(v=command) then command else [command] },
      // Entrypoint array. Not executed within a shell. The container image's ENTRYPOINT is used if this is not provided. Variable references $(VAR_NAME) are expanded using the container's environment. If a variable cannot be resolved, the reference in the input string will be unchanged. Double $$ are reduced to a single $, which allows for escaping the $(VAR_NAME) syntax: i.e. "$$(VAR_NAME)" will produce the string literal "$(VAR_NAME)". Escaped references will never be expanded, regardless of whether the variable exists or not. Cannot be updated. More info: https://kubernetes.io/docs/tasks/inject-data-application/define-command-argument-container/#running-a-command-in-a-shell
      //
      // **Note:** This function appends passed data to existing values
      withCommandMixin(command): { command+: if std.isArray(v=command) then command else [command] },
      // List of environment variables to set in the container. Cannot be updated.
      withEnv(env): { env: if std.isArray(v=env) then env else [env] },
      // List of sources to populate environment variables in the container. The keys defined within a source must be a C_IDENTIFIER. All invalid keys will be reported as an event when the container is starting. When a key exists in multiple sources, the value associated with the last source will take precedence. Values defined by an Env with a duplicate key will take precedence. Cannot be updated.
      withEnvFrom(envFrom): { envFrom: if std.isArray(v=envFrom) then envFrom else [envFrom] },
      // List of sources to populate environment variables in the container. The keys defined within a source must be a C_IDENTIFIER. All invalid keys will be reported as an event when the container is starting. When a key exists in multiple sources, the value associated with the last source will take precedence. Values defined by an Env with a duplicate key will take precedence. Cannot be updated.
      //
      // **Note:** This function appends passed data to existing values
      withEnvFromMixin(envFrom): { envFrom+: if std.isArray(v=envFrom) then envFrom else [envFrom] },
      // List of environment variables to set in the container. Cannot be updated.
      //
      // **Note:** This function appends passed data to existing values
      withEnvMixin(env): { env+: if std.isArray(v=env) then env else [env] },
      // Container image name. More info: https://kubernetes.io/docs/concepts/containers/images This field is optional to allow higher level config management to default or override container images in workload controllers like Deployments and StatefulSets.
      withImage(image): { image: image },
      // Image pull policy. One of Always, Never, IfNotPresent. Defaults to Always if :latest tag is specified, or IfNotPresent otherwise. Cannot be updated. More info: https://kubernetes.io/docs/concepts/containers/images#updating-images
      withImagePullPolicy(imagePullPolicy): { imagePullPolicy: imagePullPolicy },
      // Lifecycle describes actions that the management system should take in response to container lifecycle events. For the PostStart and PreStop lifecycle handlers, management of the container blocks until the action is complete, unless the container process fails, in which case the handler is aborted.
      withLifecycle(lifecycle): { lifecycle: lifecycle },
      // Lifecycle describes actions that the management system should take in response to container lifecycle events. For the PostStart and PreStop lifecycle handlers, management of the container blocks until the action is complete, unless the container process fails, in which case the handler is aborted.
      //
      // **Note:** This function merges passed data with existing values
      withLifecycleMixin(lifecycle): { lifecycle+: lifecycle },
      // Probe describes a health check to be performed against a container to determine whether it is alive or ready to receive traffic.
      withLivenessProbe(livenessProbe): { livenessProbe: livenessProbe },
      // Probe describes a health check to be performed against a container to determine whether it is alive or ready to receive traffic.
      //
      // **Note:** This function merges passed data with existing values
      withLivenessProbeMixin(livenessProbe): { livenessProbe+: livenessProbe },
      // Name of the container specified as a DNS_LABEL. Each container in a pod must have a unique name (DNS_LABEL). Cannot be updated.
      withName(name): { name: name },
      // List of ports to expose from the container. Not specifying a port here DOES NOT prevent that port from being exposed. Any port which is listening on the default "0.0.0.0" address inside a container will be accessible from the network. Modifying this array with strategic merge patch may corrupt the data. For more information See https://github.com/kubernetes/kubernetes/issues/108255. Cannot be updated.
      withPorts(ports): { ports: if std.isArray(v=ports) then ports else [ports] },
      // List of ports to expose from the container. Not specifying a port here DOES NOT prevent that port from being exposed. Any port which is listening on the default "0.0.0.0" address inside a container will be accessible from the network. Modifying this array with strategic merge patch may corrupt the data. For more information See https://github.com/kubernetes/kubernetes/issues/108255. Cannot be updated.
      //
      // **Note:** This function appends passed data to existing values
      withPortsMixin(ports): { ports+: if std.isArray(v=ports) then ports else [ports] },
      // Probe describes a health check to be performed against a container to determine whether it is alive or ready to receive traffic.
      withReadinessProbe(readinessProbe): { readinessProbe: readinessProbe },
      // Probe describes a health check to be performed against a container to determine whether it is alive or ready to receive traffic.
      //
      // **Note:** This function merges passed data with existing values
      withReadinessProbeMixin(readinessProbe): { readinessProbe+: readinessProbe },
      // Resources resize policy for the container.
      withResizePolicy(resizePolicy): { resizePolicy: if std.isArray(v=resizePolicy) then resizePolicy else [resizePolicy] },
      // Resources resize policy for the container.
      //
      // **Note:** This function appends passed data to existing values
      withResizePolicyMixin(resizePolicy): { resizePolicy+: if std.isArray(v=resizePolicy) then resizePolicy else [resizePolicy] },
      // ResourceRequirements describes the compute resource requirements.
      withResources(resources): { resources: resources },
      // ResourceRequirements describes the compute resource requirements.
      //
      // **Note:** This function merges passed data with existing values
      withResourcesMixin(resources): { resources+: resources },
      // RestartPolicy defines the restart behavior of individual containers in a pod. This field may only be set for init containers, and the only allowed value is "Always". For non-init containers or when this field is not specified, the restart behavior is defined by the Pod's restart policy and the container type. Setting the RestartPolicy as "Always" for the init container will have the following effect: this init container will be continually restarted on exit until all regular containers have terminated. Once all regular containers have completed, all init containers with restartPolicy "Always" will be shut down. This lifecycle differs from normal init containers and is often referred to as a "sidecar" container. Although this init container still starts in the init container sequence, it does not wait for the container to complete before proceeding to the next init container. Instead, the next init container starts immediately after this init container is started, or after any startupProbe has successfully completed.
      withRestartPolicy(restartPolicy): { restartPolicy: restartPolicy },
      // SecurityContext holds security configuration that will be applied to a container. Some fields are present in both SecurityContext and PodSecurityContext.  When both are set, the values in SecurityContext take precedence.
      withSecurityContext(securityContext): { securityContext: securityContext },
      // SecurityContext holds security configuration that will be applied to a container. Some fields are present in both SecurityContext and PodSecurityContext.  When both are set, the values in SecurityContext take precedence.
      //
      // **Note:** This function merges passed data with existing values
      withSecurityContextMixin(securityContext): { securityContext+: securityContext },
      // Probe describes a health check to be performed against a container to determine whether it is alive or ready to receive traffic.
      withStartupProbe(startupProbe): { startupProbe: startupProbe },
      // Probe describes a health check to be performed against a container to determine whether it is alive or ready to receive traffic.
      //
      // **Note:** This function merges passed data with existing values
      withStartupProbeMixin(startupProbe): { startupProbe+: startupProbe },
      // Whether this container should allocate a buffer for stdin in the container runtime. If this is not set, reads from stdin in the container will always result in EOF. Default is false.
      withStdin(stdin): { stdin: stdin },
      // Whether the container runtime should close the stdin channel after it has been opened by a single attach. When stdin is true the stdin stream will remain open across multiple attach sessions. If stdinOnce is set to true, stdin is opened on container start, is empty until the first client attaches to stdin, and then remains open and accepts data until the client disconnects, at which time stdin is closed and remains closed until the container is restarted. If this flag is false, a container processes that reads from stdin will never receive an EOF. Default is false
      withStdinOnce(stdinOnce): { stdinOnce: stdinOnce },
      // Optional: Path at which the file to which the container's termination message will be written is mounted into the container's filesystem. Message written is intended to be brief final status, such as an assertion failure message. Will be truncated by the node if greater than 4096 bytes. The total message length across all containers will be limited to 12kb. Defaults to /dev/termination-log. Cannot be updated.
      withTerminationMessagePath(terminationMessagePath): { terminationMessagePath: terminationMessagePath },
      // Indicate how the termination message should be populated. File will use the contents of terminationMessagePath to populate the container status message on both success and failure. FallbackToLogsOnError will use the last chunk of container log output if the termination message file is empty and the container exited with an error. The log output is limited to 2048 bytes or 80 lines, whichever is smaller. Defaults to File. Cannot be updated.
      withTerminationMessagePolicy(terminationMessagePolicy): { terminationMessagePolicy: terminationMessagePolicy },
      // Whether this container should allocate a TTY for itself, also requires 'stdin' to be true. Default is false.
      withTty(tty): { tty: tty },
      // volumeDevices is the list of block devices to be used by the container.
      withVolumeDevices(volumeDevices): { volumeDevices: if std.isArray(v=volumeDevices) then volumeDevices else [volumeDevices] },
      // volumeDevices is the list of block devices to be used by the container.
      //
      // **Note:** This function appends passed data to existing values
      withVolumeDevicesMixin(volumeDevices): { volumeDevices+: if std.isArray(v=volumeDevices) then volumeDevices else [volumeDevices] },
      // Pod volumes to mount into the container's filesystem. Cannot be updated.
      withVolumeMounts(volumeMounts): { volumeMounts: if std.isArray(v=volumeMounts) then volumeMounts else [volumeMounts] },
      // Pod volumes to mount into the container's filesystem. Cannot be updated.
      //
      // **Note:** This function appends passed data to existing values
      withVolumeMountsMixin(volumeMounts): { volumeMounts+: if std.isArray(v=volumeMounts) then volumeMounts else [volumeMounts] },
      // Container's working directory. If not specified, the container runtime's default will be used, which might be configured in the container image. Cannot be updated.
      withWorkingDir(workingDir): { workingDir: workingDir },
    },
    // Helpers to construct a single item of `extraEnvVars`.
    //
    // Backstage container environment variables
    extraEnvVars: {
      // EnvVarSource represents a source for the value of an EnvVar.
      valueFrom: {
        // Selects a key from a ConfigMap.
        configMapKeyRef: {
          // The key to select.
          withKey(key): { valueFrom+: { configMapKeyRef+: { key: key } } },
          // Name of the referent. This field is effectively required, but due to backwards compatibility is allowed to be empty. Instances of this type with an empty value here are almost certainly wrong. More info: https://kubernetes.io/docs/concepts/overview/working-with-objects/names/#names
          withName(name): { valueFrom+: { configMapKeyRef+: { name: name } } },
          // Specify whether the ConfigMap or its key must be defined
          withOptional(optional): { valueFrom+: { configMapKeyRef+: { optional: optional } } },
        },
        // ObjectFieldSelector selects an APIVersioned field of an object.
        fieldRef: {
          // Version of the schema the FieldPath is written in terms of, defaults to "v1".
          withApiVersion(apiVersion): { valueFrom+: { fieldRef+: { apiVersion: apiVersion } } },
          // Path of the field to select in the specified API version.
          withFieldPath(fieldPath): { valueFrom+: { fieldRef+: { fieldPath: fieldPath } } },
        },
        // ResourceFieldSelector represents container resources (cpu, memory) and their output format
        resourceFieldRef: {
          // Container name: required for volumes, optional for env vars
          withContainerName(containerName): { valueFrom+: { resourceFieldRef+: { containerName: containerName } } },
          withDivisor(divisor): { valueFrom+: { resourceFieldRef+: { divisor: divisor } } },
          // Required: resource to select
          withResource(resource): { valueFrom+: { resourceFieldRef+: { resource: resource } } },
        },
        // SecretKeySelector selects a key of a Secret.
        secretKeyRef: {
          // The key of the secret to select from.  Must be a valid secret key.
          withKey(key): { valueFrom+: { secretKeyRef+: { key: key } } },
          // Name of the referent. This field is effectively required, but due to backwards compatibility is allowed to be empty. Instances of this type with an empty value here are almost certainly wrong. More info: https://kubernetes.io/docs/concepts/overview/working-with-objects/names/#names
          withName(name): { valueFrom+: { secretKeyRef+: { name: name } } },
          // Specify whether the Secret or its key must be defined
          withOptional(optional): { valueFrom+: { secretKeyRef+: { optional: optional } } },
        },
        // Selects a key from a ConfigMap.
        withConfigMapKeyRef(configMapKeyRef): { valueFrom+: { configMapKeyRef: configMapKeyRef } },
        // Selects a key from a ConfigMap.
        //
        // **Note:** This function merges passed data with existing values
        withConfigMapKeyRefMixin(configMapKeyRef): { valueFrom+: { configMapKeyRef+: configMapKeyRef } },
        // ObjectFieldSelector selects an APIVersioned field of an object.
        withFieldRef(fieldRef): { valueFrom+: { fieldRef: fieldRef } },
        // ObjectFieldSelector selects an APIVersioned field of an object.
        //
        // **Note:** This function merges passed data with existing values
        withFieldRefMixin(fieldRef): { valueFrom+: { fieldRef+: fieldRef } },
        // ResourceFieldSelector represents container resources (cpu, memory) and their output format
        withResourceFieldRef(resourceFieldRef): { valueFrom+: { resourceFieldRef: resourceFieldRef } },
        // ResourceFieldSelector represents container resources (cpu, memory) and their output format
        //
        // **Note:** This function merges passed data with existing values
        withResourceFieldRefMixin(resourceFieldRef): { valueFrom+: { resourceFieldRef+: resourceFieldRef } },
        // SecretKeySelector selects a key of a Secret.
        withSecretKeyRef(secretKeyRef): { valueFrom+: { secretKeyRef: secretKeyRef } },
        // SecretKeySelector selects a key of a Secret.
        //
        // **Note:** This function merges passed data with existing values
        withSecretKeyRefMixin(secretKeyRef): { valueFrom+: { secretKeyRef+: secretKeyRef } },
      },
      // Name of the environment variable. Must be a C_IDENTIFIER.
      withName(name): { name: name },
      // Variable references $(VAR_NAME) are expanded using the previously defined environment variables in the container and any service environment variables. If a variable cannot be resolved, the reference in the input string will be unchanged. Double $$ are reduced to a single $, which allows for escaping the $(VAR_NAME) syntax: i.e. "$$(VAR_NAME)" will produce the string literal "$(VAR_NAME)". Escaped references will never be expanded, regardless of whether the variable exists or not. Defaults to "".
      withValue(value): { value: value },
      // EnvVarSource represents a source for the value of an EnvVar.
      withValueFrom(valueFrom): { valueFrom: valueFrom },
      // EnvVarSource represents a source for the value of an EnvVar.
      //
      // **Note:** This function merges passed data with existing values
      withValueFromMixin(valueFrom): { valueFrom+: valueFrom },
    },
    // Helpers to construct a single item of `extraPorts`.
    //
    // Extra ports to expose in the Backstage container
    extraPorts: {
      // Number of port to expose on the pod's IP address. This must be a valid port number, 0 < x < 65536.
      withContainerPort(containerPort): { containerPort: containerPort },
      // What host IP to bind the external port to.
      withHostIP(hostIP): { hostIP: hostIP },
      // Number of port to expose on the host. If specified, this must be a valid port number, 0 < x < 65536. If HostNetwork is specified, this must match ContainerPort. Most containers do not need this.
      withHostPort(hostPort): { hostPort: hostPort },
      // If specified, this must be an IANA_SVC_NAME and unique within the pod. Each named port in a pod must have a unique name. Name for the port that can be referred to by services.
      withName(name): { name: name },
      // Protocol for port. Must be UDP, TCP, or SCTP. Defaults to "TCP".
      withProtocol(protocol): { protocol: protocol },
    },
    // Helpers to construct a single item of `extraVolumeMounts`.
    //
    // Backstage container additional volume mounts
    extraVolumeMounts: {
      // Path within the container at which the volume should be mounted.  Must not contain ':'.
      withMountPath(mountPath): { mountPath: mountPath },
      // mountPropagation determines how mounts are propagated from the host to container and the other way around. When not set, MountPropagationNone is used. This field is beta in 1.10. When RecursiveReadOnly is set to IfPossible or to Enabled, MountPropagation must be None or unspecified (which defaults to None).
      withMountPropagation(mountPropagation): { mountPropagation: mountPropagation },
      // This must match the Name of a Volume.
      withName(name): { name: name },
      // Mounted read-only if true, read-write otherwise (false or unspecified). Defaults to false.
      withReadOnly(readOnly): { readOnly: readOnly },
      // RecursiveReadOnly specifies whether read-only mounts should be handled recursively.
      //
      // If ReadOnly is false, this field has no meaning and must be unspecified.
      //
      // If ReadOnly is true, and this field is set to Disabled, the mount is not made recursively read-only.  If this field is set to IfPossible, the mount is made recursively read-only, if it is supported by the container runtime.  If this field is set to Enabled, the mount is made recursively read-only if it is supported by the container runtime, otherwise the pod will not be started and an error will be generated to indicate the reason.
      //
      // If this field is set to IfPossible or Enabled, MountPropagation must be set to None (or be unspecified, which defaults to None).
      //
      // If this field is not specified, it is treated as an equivalent of Disabled.
      withRecursiveReadOnly(recursiveReadOnly): { recursiveReadOnly: recursiveReadOnly },
      // Path within the volume from which the container's volume should be mounted. Defaults to "" (volume's root).
      withSubPath(subPath): { subPath: subPath },
      // Expanded path within the volume from which the container's volume should be mounted. Behaves similarly to SubPath but environment variable references $(VAR_NAME) are expanded using the container's environment. Defaults to "" (volume's root). SubPathExpr and SubPath are mutually exclusive.
      withSubPathExpr(subPathExpr): { subPathExpr: subPathExpr },
    },
    // Helpers to construct a single item of `extraVolumes`.
    //
    // Backstage container additional volumes
    extraVolumes: {
      // Represents a Persistent Disk resource in AWS.
      //
      // An AWS EBS disk must exist before mounting to a container. The disk must also be in the same AWS zone as the kubelet. An AWS EBS disk can only be mounted as read/write once. AWS EBS volumes support ownership management and SELinux relabeling.
      awsElasticBlockStore: {
        // fsType is the filesystem type of the volume that you want to mount. Tip: Ensure that the filesystem type is supported by the host operating system. Examples: "ext4", "xfs", "ntfs". Implicitly inferred to be "ext4" if unspecified. More info: https://kubernetes.io/docs/concepts/storage/volumes#awselasticblockstore
        withFsType(fsType): { awsElasticBlockStore+: { fsType: fsType } },
        // partition is the partition in the volume that you want to mount. If omitted, the default is to mount by volume name. Examples: For volume /dev/sda1, you specify the partition as "1". Similarly, the volume partition for /dev/sda is "0" (or you can leave the property empty).
        withPartition(partition): { awsElasticBlockStore+: { partition: partition } },
        // readOnly value true will force the readOnly setting in VolumeMounts. More info: https://kubernetes.io/docs/concepts/storage/volumes#awselasticblockstore
        withReadOnly(readOnly): { awsElasticBlockStore+: { readOnly: readOnly } },
        // volumeID is unique ID of the persistent disk resource in AWS (Amazon EBS volume). More info: https://kubernetes.io/docs/concepts/storage/volumes#awselasticblockstore
        withVolumeID(volumeID): { awsElasticBlockStore+: { volumeID: volumeID } },
      },
      // AzureDisk represents an Azure Data Disk mount on the host and bind mount to the pod.
      azureDisk: {
        // cachingMode is the Host Caching mode: None, Read Only, Read Write.
        withCachingMode(cachingMode): { azureDisk+: { cachingMode: cachingMode } },
        // diskName is the Name of the data disk in the blob storage
        withDiskName(diskName): { azureDisk+: { diskName: diskName } },
        // diskURI is the URI of data disk in the blob storage
        withDiskURI(diskURI): { azureDisk+: { diskURI: diskURI } },
        // fsType is Filesystem type to mount. Must be a filesystem type supported by the host operating system. Ex. "ext4", "xfs", "ntfs". Implicitly inferred to be "ext4" if unspecified.
        withFsType(fsType): { azureDisk+: { fsType: fsType } },
        // kind expected values are Shared: multiple blob disks per storage account  Dedicated: single blob disk per storage account  Managed: azure managed data disk (only in managed availability set). defaults to shared
        withKind(kind): { azureDisk+: { kind: kind } },
        // readOnly Defaults to false (read/write). ReadOnly here will force the ReadOnly setting in VolumeMounts.
        withReadOnly(readOnly): { azureDisk+: { readOnly: readOnly } },
      },
      // AzureFile represents an Azure File Service mount on the host and bind mount to the pod.
      azureFile: {
        // readOnly defaults to false (read/write). ReadOnly here will force the ReadOnly setting in VolumeMounts.
        withReadOnly(readOnly): { azureFile+: { readOnly: readOnly } },
        // secretName is the  name of secret that contains Azure Storage Account Name and Key
        withSecretName(secretName): { azureFile+: { secretName: secretName } },
        // shareName is the azure share Name
        withShareName(shareName): { azureFile+: { shareName: shareName } },
      },
      // Represents a Ceph Filesystem mount that lasts the lifetime of a pod Cephfs volumes do not support ownership management or SELinux relabeling.
      cephfs: {
        // Transforms each element using the function f.
        mapMonitors(f): { cephfs+: { monitors: std.map(f, super.monitors) } },
        // LocalObjectReference contains enough information to let you locate the referenced object inside the same namespace.
        secretRef: {
          // Name of the referent. This field is effectively required, but due to backwards compatibility is allowed to be empty. Instances of this type with an empty value here are almost certainly wrong. More info: https://kubernetes.io/docs/concepts/overview/working-with-objects/names/#names
          withName(name): { cephfs+: { secretRef+: { name: name } } },
        },
        // monitors is Required: Monitors is a collection of Ceph monitors More info: https://examples.k8s.io/volumes/cephfs/README.md#how-to-use-it
        withMonitors(monitors): { cephfs+: { monitors: if std.isArray(v=monitors) then monitors else [monitors] } },
        // monitors is Required: Monitors is a collection of Ceph monitors More info: https://examples.k8s.io/volumes/cephfs/README.md#how-to-use-it
        //
        // **Note:** This function appends passed data to existing values
        withMonitorsMixin(monitors): { cephfs+: { monitors+: if std.isArray(v=monitors) then monitors else [monitors] } },
        // path is Optional: Used as the mounted root, rather than the full Ceph tree, default is /
        withPath(path): { cephfs+: { path: path } },
        // readOnly is Optional: Defaults to false (read/write). ReadOnly here will force the ReadOnly setting in VolumeMounts. More info: https://examples.k8s.io/volumes/cephfs/README.md#how-to-use-it
        withReadOnly(readOnly): { cephfs+: { readOnly: readOnly } },
        // secretFile is Optional: SecretFile is the path to key ring for User, default is /etc/ceph/user.secret More info: https://examples.k8s.io/volumes/cephfs/README.md#how-to-use-it
        withSecretFile(secretFile): { cephfs+: { secretFile: secretFile } },
        // LocalObjectReference contains enough information to let you locate the referenced object inside the same namespace.
        withSecretRef(secretRef): { cephfs+: { secretRef: secretRef } },
        // LocalObjectReference contains enough information to let you locate the referenced object inside the same namespace.
        //
        // **Note:** This function merges passed data with existing values
        withSecretRefMixin(secretRef): { cephfs+: { secretRef+: secretRef } },
        // user is optional: User is the rados user name, default is admin More info: https://examples.k8s.io/volumes/cephfs/README.md#how-to-use-it
        withUser(user): { cephfs+: { user: user } },
      },
      // Represents a cinder volume resource in Openstack. A Cinder volume must exist before mounting to a container. The volume must also be in the same region as the kubelet. Cinder volumes support ownership management and SELinux relabeling.
      cinder: {
        // LocalObjectReference contains enough information to let you locate the referenced object inside the same namespace.
        secretRef: {
          // Name of the referent. This field is effectively required, but due to backwards compatibility is allowed to be empty. Instances of this type with an empty value here are almost certainly wrong. More info: https://kubernetes.io/docs/concepts/overview/working-with-objects/names/#names
          withName(name): { cinder+: { secretRef+: { name: name } } },
        },
        // fsType is the filesystem type to mount. Must be a filesystem type supported by the host operating system. Examples: "ext4", "xfs", "ntfs". Implicitly inferred to be "ext4" if unspecified. More info: https://examples.k8s.io/mysql-cinder-pd/README.md
        withFsType(fsType): { cinder+: { fsType: fsType } },
        // readOnly defaults to false (read/write). ReadOnly here will force the ReadOnly setting in VolumeMounts. More info: https://examples.k8s.io/mysql-cinder-pd/README.md
        withReadOnly(readOnly): { cinder+: { readOnly: readOnly } },
        // LocalObjectReference contains enough information to let you locate the referenced object inside the same namespace.
        withSecretRef(secretRef): { cinder+: { secretRef: secretRef } },
        // LocalObjectReference contains enough information to let you locate the referenced object inside the same namespace.
        //
        // **Note:** This function merges passed data with existing values
        withSecretRefMixin(secretRef): { cinder+: { secretRef+: secretRef } },
        // volumeID used to identify the volume in cinder. More info: https://examples.k8s.io/mysql-cinder-pd/README.md
        withVolumeID(volumeID): { cinder+: { volumeID: volumeID } },
      },
      // Adapts a ConfigMap into a volume.
      //
      // The contents of the target ConfigMap's Data field will be presented in a volume as files using the keys in the Data field as the file names, unless the items element is populated with specific mappings of keys to paths. ConfigMap volumes support ownership management and SELinux relabeling.
      configMap: {
        // Helpers to construct a single item of `items`.
        //
        // items if unspecified, each key-value pair in the Data field of the referenced ConfigMap will be projected into the volume as a file whose name is the key and content is the value. If specified, the listed keys will be projected into the specified paths, and unlisted keys will not be present. If a key is specified which is not present in the ConfigMap, the volume setup will error unless it is marked optional. Paths must be relative and may not contain the '..' path or start with '..'.
        items: {
          // key is the key to project.
          withKey(key): { key: key },
          // mode is Optional: mode bits used to set permissions on this file. Must be an octal value between 0000 and 0777 or a decimal value between 0 and 511. YAML accepts both octal and decimal values, JSON requires decimal values for mode bits. If not specified, the volume defaultMode will be used. This might be in conflict with other options that affect the file mode, like fsGroup, and the result can be other mode bits set.
          withMode(mode): { mode: mode },
          // path is the relative path of the file to map the key to. May not be an absolute path. May not contain the path element '..'. May not start with the string '..'.
          withPath(path): { path: path },
        },
        // Transforms each element using the function f.
        mapItems(f): { configMap+: { items: std.map(f, super.items) } },
        // defaultMode is optional: mode bits used to set permissions on created files by default. Must be an octal value between 0000 and 0777 or a decimal value between 0 and 511. YAML accepts both octal and decimal values, JSON requires decimal values for mode bits. Defaults to 0644. Directories within the path are not affected by this setting. This might be in conflict with other options that affect the file mode, like fsGroup, and the result can be other mode bits set.
        withDefaultMode(defaultMode): { configMap+: { defaultMode: defaultMode } },
        // items if unspecified, each key-value pair in the Data field of the referenced ConfigMap will be projected into the volume as a file whose name is the key and content is the value. If specified, the listed keys will be projected into the specified paths, and unlisted keys will not be present. If a key is specified which is not present in the ConfigMap, the volume setup will error unless it is marked optional. Paths must be relative and may not contain the '..' path or start with '..'.
        withItems(items): { configMap+: { items: if std.isArray(v=items) then items else [items] } },
        // items if unspecified, each key-value pair in the Data field of the referenced ConfigMap will be projected into the volume as a file whose name is the key and content is the value. If specified, the listed keys will be projected into the specified paths, and unlisted keys will not be present. If a key is specified which is not present in the ConfigMap, the volume setup will error unless it is marked optional. Paths must be relative and may not contain the '..' path or start with '..'.
        //
        // **Note:** This function appends passed data to existing values
        withItemsMixin(items): { configMap+: { items+: if std.isArray(v=items) then items else [items] } },
        // Name of the referent. This field is effectively required, but due to backwards compatibility is allowed to be empty. Instances of this type with an empty value here are almost certainly wrong. More info: https://kubernetes.io/docs/concepts/overview/working-with-objects/names/#names
        withName(name): { configMap+: { name: name } },
        // optional specify whether the ConfigMap or its keys must be defined
        withOptional(optional): { configMap+: { optional: optional } },
      },
      // Represents a source location of a volume to mount, managed by an external CSI driver
      csi: {
        // LocalObjectReference contains enough information to let you locate the referenced object inside the same namespace.
        nodePublishSecretRef: {
          // Name of the referent. This field is effectively required, but due to backwards compatibility is allowed to be empty. Instances of this type with an empty value here are almost certainly wrong. More info: https://kubernetes.io/docs/concepts/overview/working-with-objects/names/#names
          withName(name): { csi+: { nodePublishSecretRef+: { name: name } } },
        },
        // driver is the name of the CSI driver that handles this volume. Consult with your admin for the correct name as registered in the cluster.
        withDriver(driver): { csi+: { driver: driver } },
        // fsType to mount. Ex. "ext4", "xfs", "ntfs". If not provided, the empty value is passed to the associated CSI driver which will determine the default filesystem to apply.
        withFsType(fsType): { csi+: { fsType: fsType } },
        // LocalObjectReference contains enough information to let you locate the referenced object inside the same namespace.
        withNodePublishSecretRef(nodePublishSecretRef): { csi+: { nodePublishSecretRef: nodePublishSecretRef } },
        // LocalObjectReference contains enough information to let you locate the referenced object inside the same namespace.
        //
        // **Note:** This function merges passed data with existing values
        withNodePublishSecretRefMixin(nodePublishSecretRef): { csi+: { nodePublishSecretRef+: nodePublishSecretRef } },
        // readOnly specifies a read-only configuration for the volume. Defaults to false (read/write).
        withReadOnly(readOnly): { csi+: { readOnly: readOnly } },
        // volumeAttributes stores driver-specific properties that are passed to the CSI driver. Consult your driver's documentation for supported values.
        withVolumeAttributes(volumeAttributes): { csi+: { volumeAttributes: volumeAttributes } },
        // volumeAttributes stores driver-specific properties that are passed to the CSI driver. Consult your driver's documentation for supported values.
        //
        // **Note:** This function merges passed data with existing values
        withVolumeAttributesMixin(volumeAttributes): { csi+: { volumeAttributes+: volumeAttributes } },
      },
      // DownwardAPIVolumeSource represents a volume containing downward API info. Downward API volumes support ownership management and SELinux relabeling.
      downwardAPI: {
        // Helpers to construct a single item of `items`.
        //
        // Items is a list of downward API volume file
        items: {
          // ObjectFieldSelector selects an APIVersioned field of an object.
          fieldRef: {
            // Version of the schema the FieldPath is written in terms of, defaults to "v1".
            withApiVersion(apiVersion): { fieldRef+: { apiVersion: apiVersion } },
            // Path of the field to select in the specified API version.
            withFieldPath(fieldPath): { fieldRef+: { fieldPath: fieldPath } },
          },
          // ResourceFieldSelector represents container resources (cpu, memory) and their output format
          resourceFieldRef: {
            // Container name: required for volumes, optional for env vars
            withContainerName(containerName): { resourceFieldRef+: { containerName: containerName } },
            withDivisor(divisor): { resourceFieldRef+: { divisor: divisor } },
            // Required: resource to select
            withResource(resource): { resourceFieldRef+: { resource: resource } },
          },
          // ObjectFieldSelector selects an APIVersioned field of an object.
          withFieldRef(fieldRef): { fieldRef: fieldRef },
          // ObjectFieldSelector selects an APIVersioned field of an object.
          //
          // **Note:** This function merges passed data with existing values
          withFieldRefMixin(fieldRef): { fieldRef+: fieldRef },
          // Optional: mode bits used to set permissions on this file, must be an octal value between 0000 and 0777 or a decimal value between 0 and 511. YAML accepts both octal and decimal values, JSON requires decimal values for mode bits. If not specified, the volume defaultMode will be used. This might be in conflict with other options that affect the file mode, like fsGroup, and the result can be other mode bits set.
          withMode(mode): { mode: mode },
          // Required: Path is  the relative path name of the file to be created. Must not be absolute or contain the '..' path. Must be utf-8 encoded. The first item of the relative path must not start with '..'
          withPath(path): { path: path },
          // ResourceFieldSelector represents container resources (cpu, memory) and their output format
          withResourceFieldRef(resourceFieldRef): { resourceFieldRef: resourceFieldRef },
          // ResourceFieldSelector represents container resources (cpu, memory) and their output format
          //
          // **Note:** This function merges passed data with existing values
          withResourceFieldRefMixin(resourceFieldRef): { resourceFieldRef+: resourceFieldRef },
        },
        // Transforms each element using the function f.
        mapItems(f): { downwardAPI+: { items: std.map(f, super.items) } },
        // Optional: mode bits to use on created files by default. Must be a Optional: mode bits used to set permissions on created files by default. Must be an octal value between 0000 and 0777 or a decimal value between 0 and 511. YAML accepts both octal and decimal values, JSON requires decimal values for mode bits. Defaults to 0644. Directories within the path are not affected by this setting. This might be in conflict with other options that affect the file mode, like fsGroup, and the result can be other mode bits set.
        withDefaultMode(defaultMode): { downwardAPI+: { defaultMode: defaultMode } },
        // Items is a list of downward API volume file
        withItems(items): { downwardAPI+: { items: if std.isArray(v=items) then items else [items] } },
        // Items is a list of downward API volume file
        //
        // **Note:** This function appends passed data to existing values
        withItemsMixin(items): { downwardAPI+: { items+: if std.isArray(v=items) then items else [items] } },
      },
      // Represents an empty directory for a pod. Empty directory volumes support ownership management and SELinux relabeling.
      emptyDir: {
        // medium represents what type of storage medium should back this directory. The default is "" which means to use the node's default medium. Must be an empty string (default) or Memory. More info: https://kubernetes.io/docs/concepts/storage/volumes#emptydir
        withMedium(medium): { emptyDir+: { medium: medium } },
        withSizeLimit(sizeLimit): { emptyDir+: { sizeLimit: sizeLimit } },
      },
      // Represents an ephemeral volume that is handled by a normal storage driver.
      ephemeral: {
        // PersistentVolumeClaimTemplate is used to produce PersistentVolumeClaim objects as part of an EphemeralVolumeSource.
        volumeClaimTemplate: {
          // ObjectMeta is metadata that all persisted resources must have, which includes all objects users must create.
          metadata: {
            // Helpers to construct a single item of `managedFields`.
            //
            // ManagedFields maps workflow-id and version to the set of fields that are managed by that workflow. This is mostly for internal housekeeping, and users typically shouldn't need to set or understand this field. A workflow can be the user's name, a controller's name, or the name of a specific apply path like "ci-cd". The set of fields is always in the version that the workflow used when modifying the object.
            managedFields: {
              // APIVersion defines the version of this resource that this field set applies to. The format is "group/version" just like the top-level APIVersion field. It is necessary to track the version of a field set because it cannot be automatically converted.
              withApiVersion(apiVersion): { apiVersion: apiVersion },
              // FieldsType is the discriminator for the different fields format and version. There is currently only one possible value: "FieldsV1"
              withFieldsType(fieldsType): { fieldsType: fieldsType },
              // FieldsV1 stores a set of fields in a data structure like a Trie, in JSON format.
              //
              // Each key is either a '.' representing the field itself, and will always map to an empty set, or a string representing a sub-field or item. The string will follow one of these four formats: 'f:<name>', where <name> is the name of a field in a struct, or key in a map 'v:<value>', where <value> is the exact json formatted value of a list item 'i:<index>', where <index> is position of a item in a list 'k:<keys>', where <keys> is a map of  a list item's key fields to their unique values If a key maps to an empty Fields value, the field that key represents is part of the set.
              //
              // The exact format is defined in sigs.k8s.io/structured-merge-diff
              withFieldsV1(fieldsV1): { fieldsV1: fieldsV1 },
              // FieldsV1 stores a set of fields in a data structure like a Trie, in JSON format.
              //
              // Each key is either a '.' representing the field itself, and will always map to an empty set, or a string representing a sub-field or item. The string will follow one of these four formats: 'f:<name>', where <name> is the name of a field in a struct, or key in a map 'v:<value>', where <value> is the exact json formatted value of a list item 'i:<index>', where <index> is position of a item in a list 'k:<keys>', where <keys> is a map of  a list item's key fields to their unique values If a key maps to an empty Fields value, the field that key represents is part of the set.
              //
              // The exact format is defined in sigs.k8s.io/structured-merge-diff
              //
              // **Note:** This function merges passed data with existing values
              withFieldsV1Mixin(fieldsV1): { fieldsV1+: fieldsV1 },
              // Manager is an identifier of the workflow managing these fields.
              withManager(manager): { manager: manager },
              // Operation is the type of operation which lead to this ManagedFieldsEntry being created. The only valid values for this field are 'Apply' and 'Update'.
              withOperation(operation): { operation: operation },
              // Subresource is the name of the subresource used to update that object, or empty string if the object was updated through the main resource. The value of this field is used to distinguish between managers, even if they share the same name. For example, a status update will be distinct from a regular update using the same manager name. Note that the APIVersion field is not related to the Subresource field and it always corresponds to the version of the main resource.
              withSubresource(subresource): { subresource: subresource },
              // Time is a wrapper around time.Time which supports correct marshaling to YAML and JSON.  Wrappers are provided for many of the factory methods that the time package offers.
              withTime(time): { time: time },
            },
            // Transforms each element using the function f.
            mapFinalizers(f): { ephemeral+: { volumeClaimTemplate+: { metadata+: { finalizers: std.map(f, super.finalizers) } } } },
            // Transforms each element using the function f.
            mapManagedFields(f): { ephemeral+: { volumeClaimTemplate+: { metadata+: { managedFields: std.map(f, super.managedFields) } } } },
            // Transforms each element using the function f.
            mapOwnerReferences(f): { ephemeral+: { volumeClaimTemplate+: { metadata+: { ownerReferences: std.map(f, super.ownerReferences) } } } },
            // Transforms the element whose `name` matches using transformFunc.
            mapOwnerReferencesByName(name, transformFunc): { ephemeral+: { volumeClaimTemplate+: { metadata+: { ownerReferences: [if c.name == name then transformFunc(c) else c for c in super.ownerReferences] } } } },
            // Helpers to construct a single item of `ownerReferences`.
            //
            // List of objects depended by this object. If ALL objects in the list have been deleted, this object will be garbage collected. If this object is managed by a controller, then an entry in this list will point to this controller, with the controller field set to true. There cannot be more than one managing controller.
            ownerReferences: {
              // API version of the referent.
              withApiVersion(apiVersion): { apiVersion: apiVersion },
              // If true, AND if the owner has the "foregroundDeletion" finalizer, then the owner cannot be deleted from the key-value store until this reference is removed. See https://kubernetes.io/docs/concepts/architecture/garbage-collection/#foreground-deletion for how the garbage collector interacts with this field and enforces the foreground deletion. Defaults to false. To set this field, a user needs "delete" permission of the owner, otherwise 422 (Unprocessable Entity) will be returned.
              withBlockOwnerDeletion(blockOwnerDeletion): { blockOwnerDeletion: blockOwnerDeletion },
              // If true, this reference points to the managing controller.
              withController(controller): { controller: controller },
              // Kind of the referent. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
              withKind(kind): { kind: kind },
              // Name of the referent. More info: https://kubernetes.io/docs/concepts/overview/working-with-objects/names#names
              withName(name): { name: name },
              // UID of the referent. More info: https://kubernetes.io/docs/concepts/overview/working-with-objects/names#uids
              withUid(uid): { uid: uid },
            },
            // Annotations is an unstructured key value map stored with a resource that may be set by external tools to store and retrieve arbitrary metadata. They are not queryable and should be preserved when modifying objects. More info: https://kubernetes.io/docs/concepts/overview/working-with-objects/annotations
            withAnnotations(annotations): { ephemeral+: { volumeClaimTemplate+: { metadata+: { annotations: annotations } } } },
            // Annotations is an unstructured key value map stored with a resource that may be set by external tools to store and retrieve arbitrary metadata. They are not queryable and should be preserved when modifying objects. More info: https://kubernetes.io/docs/concepts/overview/working-with-objects/annotations
            //
            // **Note:** This function merges passed data with existing values
            withAnnotationsMixin(annotations): { ephemeral+: { volumeClaimTemplate+: { metadata+: { annotations+: annotations } } } },
            // Time is a wrapper around time.Time which supports correct marshaling to YAML and JSON.  Wrappers are provided for many of the factory methods that the time package offers.
            withCreationTimestamp(creationTimestamp): { ephemeral+: { volumeClaimTemplate+: { metadata+: { creationTimestamp: creationTimestamp } } } },
            // Number of seconds allowed for this object to gracefully terminate before it will be removed from the system. Only set when deletionTimestamp is also set. May only be shortened. Read-only.
            withDeletionGracePeriodSeconds(deletionGracePeriodSeconds): { ephemeral+: { volumeClaimTemplate+: { metadata+: { deletionGracePeriodSeconds: deletionGracePeriodSeconds } } } },
            // Time is a wrapper around time.Time which supports correct marshaling to YAML and JSON.  Wrappers are provided for many of the factory methods that the time package offers.
            withDeletionTimestamp(deletionTimestamp): { ephemeral+: { volumeClaimTemplate+: { metadata+: { deletionTimestamp: deletionTimestamp } } } },
            // Must be empty before the object is deleted from the registry. Each entry is an identifier for the responsible component that will remove the entry from the list. If the deletionTimestamp of the object is non-nil, entries in this list can only be removed. Finalizers may be processed and removed in any order.  Order is NOT enforced because it introduces significant risk of stuck finalizers. finalizers is a shared field, any actor with permission can reorder it. If the finalizer list is processed in order, then this can lead to a situation in which the component responsible for the first finalizer in the list is waiting for a signal (field value, external system, or other) produced by a component responsible for a finalizer later in the list, resulting in a deadlock. Without enforced ordering finalizers are free to order amongst themselves and are not vulnerable to ordering changes in the list.
            withFinalizers(finalizers): { ephemeral+: { volumeClaimTemplate+: { metadata+: { finalizers: if std.isArray(v=finalizers) then finalizers else [finalizers] } } } },
            // Must be empty before the object is deleted from the registry. Each entry is an identifier for the responsible component that will remove the entry from the list. If the deletionTimestamp of the object is non-nil, entries in this list can only be removed. Finalizers may be processed and removed in any order.  Order is NOT enforced because it introduces significant risk of stuck finalizers. finalizers is a shared field, any actor with permission can reorder it. If the finalizer list is processed in order, then this can lead to a situation in which the component responsible for the first finalizer in the list is waiting for a signal (field value, external system, or other) produced by a component responsible for a finalizer later in the list, resulting in a deadlock. Without enforced ordering finalizers are free to order amongst themselves and are not vulnerable to ordering changes in the list.
            //
            // **Note:** This function appends passed data to existing values
            withFinalizersMixin(finalizers): { ephemeral+: { volumeClaimTemplate+: { metadata+: { finalizers+: if std.isArray(v=finalizers) then finalizers else [finalizers] } } } },
            // GenerateName is an optional prefix, used by the server, to generate a unique name ONLY IF the Name field has not been provided. If this field is used, the name returned to the client will be different than the name passed. This value will also be combined with a unique suffix. The provided value has the same validation rules as the Name field, and may be truncated by the length of the suffix required to make the value unique on the server.
            //
            // If this field is specified and the generated name exists, the server will return a 409.
            //
            // Applied only if Name is not specified. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#idempotency
            withGenerateName(generateName): { ephemeral+: { volumeClaimTemplate+: { metadata+: { generateName: generateName } } } },
            // A sequence number representing a specific generation of the desired state. Populated by the system. Read-only.
            withGeneration(generation): { ephemeral+: { volumeClaimTemplate+: { metadata+: { generation: generation } } } },
            // Map of string keys and values that can be used to organize and categorize (scope and select) objects. May match selectors of replication controllers and services. More info: https://kubernetes.io/docs/concepts/overview/working-with-objects/labels
            withLabels(labels): { ephemeral+: { volumeClaimTemplate+: { metadata+: { labels: labels } } } },
            // Map of string keys and values that can be used to organize and categorize (scope and select) objects. May match selectors of replication controllers and services. More info: https://kubernetes.io/docs/concepts/overview/working-with-objects/labels
            //
            // **Note:** This function merges passed data with existing values
            withLabelsMixin(labels): { ephemeral+: { volumeClaimTemplate+: { metadata+: { labels+: labels } } } },
            // ManagedFields maps workflow-id and version to the set of fields that are managed by that workflow. This is mostly for internal housekeeping, and users typically shouldn't need to set or understand this field. A workflow can be the user's name, a controller's name, or the name of a specific apply path like "ci-cd". The set of fields is always in the version that the workflow used when modifying the object.
            withManagedFields(managedFields): { ephemeral+: { volumeClaimTemplate+: { metadata+: { managedFields: if std.isArray(v=managedFields) then managedFields else [managedFields] } } } },
            // ManagedFields maps workflow-id and version to the set of fields that are managed by that workflow. This is mostly for internal housekeeping, and users typically shouldn't need to set or understand this field. A workflow can be the user's name, a controller's name, or the name of a specific apply path like "ci-cd". The set of fields is always in the version that the workflow used when modifying the object.
            //
            // **Note:** This function appends passed data to existing values
            withManagedFieldsMixin(managedFields): { ephemeral+: { volumeClaimTemplate+: { metadata+: { managedFields+: if std.isArray(v=managedFields) then managedFields else [managedFields] } } } },
            // Name must be unique within a namespace. Is required when creating resources, although some resources may allow a client to request the generation of an appropriate name automatically. Name is primarily intended for creation idempotence and configuration definition. Cannot be updated. More info: https://kubernetes.io/docs/concepts/overview/working-with-objects/names#names
            withName(name): { ephemeral+: { volumeClaimTemplate+: { metadata+: { name: name } } } },
            // Namespace defines the space within which each name must be unique. An empty namespace is equivalent to the "default" namespace, but "default" is the canonical representation. Not all objects are required to be scoped to a namespace - the value of this field for those objects will be empty.
            //
            // Must be a DNS_LABEL. Cannot be updated. More info: https://kubernetes.io/docs/concepts/overview/working-with-objects/namespaces
            withNamespace(namespace): { ephemeral+: { volumeClaimTemplate+: { metadata+: { namespace: namespace } } } },
            // List of objects depended by this object. If ALL objects in the list have been deleted, this object will be garbage collected. If this object is managed by a controller, then an entry in this list will point to this controller, with the controller field set to true. There cannot be more than one managing controller.
            withOwnerReferences(ownerReferences): { ephemeral+: { volumeClaimTemplate+: { metadata+: { ownerReferences: if std.isArray(v=ownerReferences) then ownerReferences else [ownerReferences] } } } },
            // List of objects depended by this object. If ALL objects in the list have been deleted, this object will be garbage collected. If this object is managed by a controller, then an entry in this list will point to this controller, with the controller field set to true. There cannot be more than one managing controller.
            //
            // **Note:** This function appends passed data to existing values
            withOwnerReferencesMixin(ownerReferences): { ephemeral+: { volumeClaimTemplate+: { metadata+: { ownerReferences+: if std.isArray(v=ownerReferences) then ownerReferences else [ownerReferences] } } } },
            // An opaque value that represents the internal version of this object that can be used by clients to determine when objects have changed. May be used for optimistic concurrency, change detection, and the watch operation on a resource or set of resources. Clients must treat these values as opaque and passed unmodified back to the server. They may only be valid for a particular resource or set of resources.
            //
            // Populated by the system. Read-only. Value must be treated as opaque by clients and . More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#concurrency-control-and-consistency
            withResourceVersion(resourceVersion): { ephemeral+: { volumeClaimTemplate+: { metadata+: { resourceVersion: resourceVersion } } } },
            // Deprecated: selfLink is a legacy read-only field that is no longer populated by the system.
            withSelfLink(selfLink): { ephemeral+: { volumeClaimTemplate+: { metadata+: { selfLink: selfLink } } } },
            // UID is the unique in time and space value for this object. It is typically generated by the server on successful creation of a resource and is not allowed to change on PUT operations.
            //
            // Populated by the system. Read-only. More info: https://kubernetes.io/docs/concepts/overview/working-with-objects/names#uids
            withUid(uid): { ephemeral+: { volumeClaimTemplate+: { metadata+: { uid: uid } } } },
          },
          // PersistentVolumeClaimSpec describes the common attributes of storage devices and allows a Source for provider-specific attributes
          spec: {
            // TypedLocalObjectReference contains enough information to let you locate the typed referenced object inside the same namespace.
            dataSource: {
              // APIGroup is the group for the resource being referenced. If APIGroup is not specified, the specified Kind must be in the core API group. For any other third-party types, APIGroup is required.
              withApiGroup(apiGroup): { ephemeral+: { volumeClaimTemplate+: { spec+: { dataSource+: { apiGroup: apiGroup } } } } },
              // Kind is the type of resource being referenced
              withKind(kind): { ephemeral+: { volumeClaimTemplate+: { spec+: { dataSource+: { kind: kind } } } } },
              // Name is the name of resource being referenced
              withName(name): { ephemeral+: { volumeClaimTemplate+: { spec+: { dataSource+: { name: name } } } } },
            },
            // TypedObjectReference contains enough information to let you locate the typed referenced object
            dataSourceRef: {
              // APIGroup is the group for the resource being referenced. If APIGroup is not specified, the specified Kind must be in the core API group. For any other third-party types, APIGroup is required.
              withApiGroup(apiGroup): { ephemeral+: { volumeClaimTemplate+: { spec+: { dataSourceRef+: { apiGroup: apiGroup } } } } },
              // Kind is the type of resource being referenced
              withKind(kind): { ephemeral+: { volumeClaimTemplate+: { spec+: { dataSourceRef+: { kind: kind } } } } },
              // Name is the name of resource being referenced
              withName(name): { ephemeral+: { volumeClaimTemplate+: { spec+: { dataSourceRef+: { name: name } } } } },
              // Namespace is the namespace of resource being referenced Note that when a namespace is specified, a gateway.networking.k8s.io/ReferenceGrant object is required in the referent namespace to allow that namespace's owner to accept the reference. See the ReferenceGrant documentation for details. (Alpha) This field requires the CrossNamespaceVolumeDataSource feature gate to be enabled.
              withNamespace(namespace): { ephemeral+: { volumeClaimTemplate+: { spec+: { dataSourceRef+: { namespace: namespace } } } } },
            },
            // Transforms each element using the function f.
            mapAccessModes(f): { ephemeral+: { volumeClaimTemplate+: { spec+: { accessModes: std.map(f, super.accessModes) } } } },
            // VolumeResourceRequirements describes the storage resource requirements for a volume.
            resources: {
              // Limits describes the maximum amount of compute resources allowed. More info: https://kubernetes.io/docs/concepts/configuration/manage-resources-containers/
              withLimits(limits): { ephemeral+: { volumeClaimTemplate+: { spec+: { resources+: { limits: limits } } } } },
              // Limits describes the maximum amount of compute resources allowed. More info: https://kubernetes.io/docs/concepts/configuration/manage-resources-containers/
              //
              // **Note:** This function merges passed data with existing values
              withLimitsMixin(limits): { ephemeral+: { volumeClaimTemplate+: { spec+: { resources+: { limits+: limits } } } } },
              // Requests describes the minimum amount of compute resources required. If Requests is omitted for a container, it defaults to Limits if that is explicitly specified, otherwise to an implementation-defined value. Requests cannot exceed Limits. More info: https://kubernetes.io/docs/concepts/configuration/manage-resources-containers/
              withRequests(requests): { ephemeral+: { volumeClaimTemplate+: { spec+: { resources+: { requests: requests } } } } },
              // Requests describes the minimum amount of compute resources required. If Requests is omitted for a container, it defaults to Limits if that is explicitly specified, otherwise to an implementation-defined value. Requests cannot exceed Limits. More info: https://kubernetes.io/docs/concepts/configuration/manage-resources-containers/
              //
              // **Note:** This function merges passed data with existing values
              withRequestsMixin(requests): { ephemeral+: { volumeClaimTemplate+: { spec+: { resources+: { requests+: requests } } } } },
            },
            // A label selector is a label query over a set of resources. The result of matchLabels and matchExpressions are ANDed. An empty label selector matches all objects. A null label selector matches no objects.
            selector: {
              // Transforms each element using the function f.
              mapMatchExpressions(f): { ephemeral+: { volumeClaimTemplate+: { spec+: { selector+: { matchExpressions: std.map(f, super.matchExpressions) } } } } },
              // Helpers to construct a single item of `matchExpressions`.
              //
              // matchExpressions is a list of label selector requirements. The requirements are ANDed.
              matchExpressions: {
                // Transforms each element using the function f.
                mapValues(f): { values: std.map(f, super.values) },
                // key is the label key that the selector applies to.
                withKey(key): { key: key },
                // operator represents a key's relationship to a set of values. Valid operators are In, NotIn, Exists and DoesNotExist.
                withOperator(operator): { operator: operator },
                // values is an array of string values. If the operator is In or NotIn, the values array must be non-empty. If the operator is Exists or DoesNotExist, the values array must be empty. This array is replaced during a strategic merge patch.
                withValues(values): { values: if std.isArray(v=values) then values else [values] },
                // values is an array of string values. If the operator is In or NotIn, the values array must be non-empty. If the operator is Exists or DoesNotExist, the values array must be empty. This array is replaced during a strategic merge patch.
                //
                // **Note:** This function appends passed data to existing values
                withValuesMixin(values): { values+: if std.isArray(v=values) then values else [values] },
              },
              // matchExpressions is a list of label selector requirements. The requirements are ANDed.
              withMatchExpressions(matchExpressions): { ephemeral+: { volumeClaimTemplate+: { spec+: { selector+: { matchExpressions: if std.isArray(v=matchExpressions) then matchExpressions else [matchExpressions] } } } } },
              // matchExpressions is a list of label selector requirements. The requirements are ANDed.
              //
              // **Note:** This function appends passed data to existing values
              withMatchExpressionsMixin(matchExpressions): { ephemeral+: { volumeClaimTemplate+: { spec+: { selector+: { matchExpressions+: if std.isArray(v=matchExpressions) then matchExpressions else [matchExpressions] } } } } },
              // matchLabels is a map of {key,value} pairs. A single {key,value} in the matchLabels map is equivalent to an element of matchExpressions, whose key field is "key", the operator is "In", and the values array contains only "value". The requirements are ANDed.
              withMatchLabels(matchLabels): { ephemeral+: { volumeClaimTemplate+: { spec+: { selector+: { matchLabels: matchLabels } } } } },
              // matchLabels is a map of {key,value} pairs. A single {key,value} in the matchLabels map is equivalent to an element of matchExpressions, whose key field is "key", the operator is "In", and the values array contains only "value". The requirements are ANDed.
              //
              // **Note:** This function merges passed data with existing values
              withMatchLabelsMixin(matchLabels): { ephemeral+: { volumeClaimTemplate+: { spec+: { selector+: { matchLabels+: matchLabels } } } } },
            },
            // accessModes contains the desired access modes the volume should have. More info: https://kubernetes.io/docs/concepts/storage/persistent-volumes#access-modes-1
            withAccessModes(accessModes): { ephemeral+: { volumeClaimTemplate+: { spec+: { accessModes: if std.isArray(v=accessModes) then accessModes else [accessModes] } } } },
            // accessModes contains the desired access modes the volume should have. More info: https://kubernetes.io/docs/concepts/storage/persistent-volumes#access-modes-1
            //
            // **Note:** This function appends passed data to existing values
            withAccessModesMixin(accessModes): { ephemeral+: { volumeClaimTemplate+: { spec+: { accessModes+: if std.isArray(v=accessModes) then accessModes else [accessModes] } } } },
            // TypedLocalObjectReference contains enough information to let you locate the typed referenced object inside the same namespace.
            withDataSource(dataSource): { ephemeral+: { volumeClaimTemplate+: { spec+: { dataSource: dataSource } } } },
            // TypedLocalObjectReference contains enough information to let you locate the typed referenced object inside the same namespace.
            //
            // **Note:** This function merges passed data with existing values
            withDataSourceMixin(dataSource): { ephemeral+: { volumeClaimTemplate+: { spec+: { dataSource+: dataSource } } } },
            // TypedObjectReference contains enough information to let you locate the typed referenced object
            withDataSourceRef(dataSourceRef): { ephemeral+: { volumeClaimTemplate+: { spec+: { dataSourceRef: dataSourceRef } } } },
            // TypedObjectReference contains enough information to let you locate the typed referenced object
            //
            // **Note:** This function merges passed data with existing values
            withDataSourceRefMixin(dataSourceRef): { ephemeral+: { volumeClaimTemplate+: { spec+: { dataSourceRef+: dataSourceRef } } } },
            // VolumeResourceRequirements describes the storage resource requirements for a volume.
            withResources(resources): { ephemeral+: { volumeClaimTemplate+: { spec+: { resources: resources } } } },
            // VolumeResourceRequirements describes the storage resource requirements for a volume.
            //
            // **Note:** This function merges passed data with existing values
            withResourcesMixin(resources): { ephemeral+: { volumeClaimTemplate+: { spec+: { resources+: resources } } } },
            // A label selector is a label query over a set of resources. The result of matchLabels and matchExpressions are ANDed. An empty label selector matches all objects. A null label selector matches no objects.
            withSelector(selector): { ephemeral+: { volumeClaimTemplate+: { spec+: { selector: selector } } } },
            // A label selector is a label query over a set of resources. The result of matchLabels and matchExpressions are ANDed. An empty label selector matches all objects. A null label selector matches no objects.
            //
            // **Note:** This function merges passed data with existing values
            withSelectorMixin(selector): { ephemeral+: { volumeClaimTemplate+: { spec+: { selector+: selector } } } },
            // storageClassName is the name of the StorageClass required by the claim. More info: https://kubernetes.io/docs/concepts/storage/persistent-volumes#class-1
            withStorageClassName(storageClassName): { ephemeral+: { volumeClaimTemplate+: { spec+: { storageClassName: storageClassName } } } },
            // volumeAttributesClassName may be used to set the VolumeAttributesClass used by this claim. If specified, the CSI driver will create or update the volume with the attributes defined in the corresponding VolumeAttributesClass. This has a different purpose than storageClassName, it can be changed after the claim is created. An empty string value means that no VolumeAttributesClass will be applied to the claim but it's not allowed to reset this field to empty string once it is set. If unspecified and the PersistentVolumeClaim is unbound, the default VolumeAttributesClass will be set by the persistentvolume controller if it exists. If the resource referred to by volumeAttributesClass does not exist, this PersistentVolumeClaim will be set to a Pending state, as reflected by the modifyVolumeStatus field, until such as a resource exists. More info: https://kubernetes.io/docs/concepts/storage/volume-attributes-classes/ (Beta) Using this field requires the VolumeAttributesClass feature gate to be enabled (off by default).
            withVolumeAttributesClassName(volumeAttributesClassName): { ephemeral+: { volumeClaimTemplate+: { spec+: { volumeAttributesClassName: volumeAttributesClassName } } } },
            // volumeMode defines what type of volume is required by the claim. Value of Filesystem is implied when not included in claim spec.
            withVolumeMode(volumeMode): { ephemeral+: { volumeClaimTemplate+: { spec+: { volumeMode: volumeMode } } } },
            // volumeName is the binding reference to the PersistentVolume backing this claim.
            withVolumeName(volumeName): { ephemeral+: { volumeClaimTemplate+: { spec+: { volumeName: volumeName } } } },
          },
          // ObjectMeta is metadata that all persisted resources must have, which includes all objects users must create.
          withMetadata(metadata): { ephemeral+: { volumeClaimTemplate+: { metadata: metadata } } },
          // ObjectMeta is metadata that all persisted resources must have, which includes all objects users must create.
          //
          // **Note:** This function merges passed data with existing values
          withMetadataMixin(metadata): { ephemeral+: { volumeClaimTemplate+: { metadata+: metadata } } },
          // PersistentVolumeClaimSpec describes the common attributes of storage devices and allows a Source for provider-specific attributes
          withSpec(spec): { ephemeral+: { volumeClaimTemplate+: { spec: spec } } },
          // PersistentVolumeClaimSpec describes the common attributes of storage devices and allows a Source for provider-specific attributes
          //
          // **Note:** This function merges passed data with existing values
          withSpecMixin(spec): { ephemeral+: { volumeClaimTemplate+: { spec+: spec } } },
        },
        // PersistentVolumeClaimTemplate is used to produce PersistentVolumeClaim objects as part of an EphemeralVolumeSource.
        withVolumeClaimTemplate(volumeClaimTemplate): { ephemeral+: { volumeClaimTemplate: volumeClaimTemplate } },
        // PersistentVolumeClaimTemplate is used to produce PersistentVolumeClaim objects as part of an EphemeralVolumeSource.
        //
        // **Note:** This function merges passed data with existing values
        withVolumeClaimTemplateMixin(volumeClaimTemplate): { ephemeral+: { volumeClaimTemplate+: volumeClaimTemplate } },
      },
      // Represents a Fibre Channel volume. Fibre Channel volumes can only be mounted as read/write once. Fibre Channel volumes support ownership management and SELinux relabeling.
      fc: {
        // Transforms each element using the function f.
        mapTargetWWNs(f): { fc+: { targetWWNs: std.map(f, super.targetWWNs) } },
        // Transforms each element using the function f.
        mapWwids(f): { fc+: { wwids: std.map(f, super.wwids) } },
        // fsType is the filesystem type to mount. Must be a filesystem type supported by the host operating system. Ex. "ext4", "xfs", "ntfs". Implicitly inferred to be "ext4" if unspecified.
        withFsType(fsType): { fc+: { fsType: fsType } },
        // lun is Optional: FC target lun number
        withLun(lun): { fc+: { lun: lun } },
        // readOnly is Optional: Defaults to false (read/write). ReadOnly here will force the ReadOnly setting in VolumeMounts.
        withReadOnly(readOnly): { fc+: { readOnly: readOnly } },
        // targetWWNs is Optional: FC target worldwide names (WWNs)
        withTargetWWNs(targetWWNs): { fc+: { targetWWNs: if std.isArray(v=targetWWNs) then targetWWNs else [targetWWNs] } },
        // targetWWNs is Optional: FC target worldwide names (WWNs)
        //
        // **Note:** This function appends passed data to existing values
        withTargetWWNsMixin(targetWWNs): { fc+: { targetWWNs+: if std.isArray(v=targetWWNs) then targetWWNs else [targetWWNs] } },
        // wwids Optional: FC volume world wide identifiers (wwids) Either wwids or combination of targetWWNs and lun must be set, but not both simultaneously.
        withWwids(wwids): { fc+: { wwids: if std.isArray(v=wwids) then wwids else [wwids] } },
        // wwids Optional: FC volume world wide identifiers (wwids) Either wwids or combination of targetWWNs and lun must be set, but not both simultaneously.
        //
        // **Note:** This function appends passed data to existing values
        withWwidsMixin(wwids): { fc+: { wwids+: if std.isArray(v=wwids) then wwids else [wwids] } },
      },
      // FlexVolume represents a generic volume resource that is provisioned/attached using an exec based plugin.
      flexVolume: {
        // LocalObjectReference contains enough information to let you locate the referenced object inside the same namespace.
        secretRef: {
          // Name of the referent. This field is effectively required, but due to backwards compatibility is allowed to be empty. Instances of this type with an empty value here are almost certainly wrong. More info: https://kubernetes.io/docs/concepts/overview/working-with-objects/names/#names
          withName(name): { flexVolume+: { secretRef+: { name: name } } },
        },
        // driver is the name of the driver to use for this volume.
        withDriver(driver): { flexVolume+: { driver: driver } },
        // fsType is the filesystem type to mount. Must be a filesystem type supported by the host operating system. Ex. "ext4", "xfs", "ntfs". The default filesystem depends on FlexVolume script.
        withFsType(fsType): { flexVolume+: { fsType: fsType } },
        // options is Optional: this field holds extra command options if any.
        withOptions(options): { flexVolume+: { options: options } },
        // options is Optional: this field holds extra command options if any.
        //
        // **Note:** This function merges passed data with existing values
        withOptionsMixin(options): { flexVolume+: { options+: options } },
        // readOnly is Optional: defaults to false (read/write). ReadOnly here will force the ReadOnly setting in VolumeMounts.
        withReadOnly(readOnly): { flexVolume+: { readOnly: readOnly } },
        // LocalObjectReference contains enough information to let you locate the referenced object inside the same namespace.
        withSecretRef(secretRef): { flexVolume+: { secretRef: secretRef } },
        // LocalObjectReference contains enough information to let you locate the referenced object inside the same namespace.
        //
        // **Note:** This function merges passed data with existing values
        withSecretRefMixin(secretRef): { flexVolume+: { secretRef+: secretRef } },
      },
      // Represents a Flocker volume mounted by the Flocker agent. One and only one of datasetName and datasetUUID should be set. Flocker volumes do not support ownership management or SELinux relabeling.
      flocker: {
        // datasetName is Name of the dataset stored as metadata -> name on the dataset for Flocker should be considered as deprecated
        withDatasetName(datasetName): { flocker+: { datasetName: datasetName } },
        // datasetUUID is the UUID of the dataset. This is unique identifier of a Flocker dataset
        withDatasetUUID(datasetUUID): { flocker+: { datasetUUID: datasetUUID } },
      },
      // Represents a Persistent Disk resource in Google Compute Engine.
      //
      // A GCE PD must exist before mounting to a container. The disk must also be in the same GCE project and zone as the kubelet. A GCE PD can only be mounted as read/write once or read-only many times. GCE PDs support ownership management and SELinux relabeling.
      gcePersistentDisk: {
        // fsType is filesystem type of the volume that you want to mount. Tip: Ensure that the filesystem type is supported by the host operating system. Examples: "ext4", "xfs", "ntfs". Implicitly inferred to be "ext4" if unspecified. More info: https://kubernetes.io/docs/concepts/storage/volumes#gcepersistentdisk
        withFsType(fsType): { gcePersistentDisk+: { fsType: fsType } },
        // partition is the partition in the volume that you want to mount. If omitted, the default is to mount by volume name. Examples: For volume /dev/sda1, you specify the partition as "1". Similarly, the volume partition for /dev/sda is "0" (or you can leave the property empty). More info: https://kubernetes.io/docs/concepts/storage/volumes#gcepersistentdisk
        withPartition(partition): { gcePersistentDisk+: { partition: partition } },
        // pdName is unique name of the PD resource in GCE. Used to identify the disk in GCE. More info: https://kubernetes.io/docs/concepts/storage/volumes#gcepersistentdisk
        withPdName(pdName): { gcePersistentDisk+: { pdName: pdName } },
        // readOnly here will force the ReadOnly setting in VolumeMounts. Defaults to false. More info: https://kubernetes.io/docs/concepts/storage/volumes#gcepersistentdisk
        withReadOnly(readOnly): { gcePersistentDisk+: { readOnly: readOnly } },
      },
      // Represents a volume that is populated with the contents of a git repository. Git repo volumes do not support ownership management. Git repo volumes support SELinux relabeling.
      //
      // DEPRECATED: GitRepo is deprecated. To provision a container with a git repo, mount an EmptyDir into an InitContainer that clones the repo using git, then mount the EmptyDir into the Pod's container.
      gitRepo: {
        // directory is the target directory name. Must not contain or start with '..'.  If '.' is supplied, the volume directory will be the git repository.  Otherwise, if specified, the volume will contain the git repository in the subdirectory with the given name.
        withDirectory(directory): { gitRepo+: { directory: directory } },
        // repository is the URL
        withRepository(repository): { gitRepo+: { repository: repository } },
        // revision is the commit hash for the specified revision.
        withRevision(revision): { gitRepo+: { revision: revision } },
      },
      // Represents a Glusterfs mount that lasts the lifetime of a pod. Glusterfs volumes do not support ownership management or SELinux relabeling.
      glusterfs: {
        // endpoints is the endpoint name that details Glusterfs topology. More info: https://examples.k8s.io/volumes/glusterfs/README.md#create-a-pod
        withEndpoints(endpoints): { glusterfs+: { endpoints: endpoints } },
        // path is the Glusterfs volume path. More info: https://examples.k8s.io/volumes/glusterfs/README.md#create-a-pod
        withPath(path): { glusterfs+: { path: path } },
        // readOnly here will force the Glusterfs volume to be mounted with read-only permissions. Defaults to false. More info: https://examples.k8s.io/volumes/glusterfs/README.md#create-a-pod
        withReadOnly(readOnly): { glusterfs+: { readOnly: readOnly } },
      },
      // Represents a host path mapped into a pod. Host path volumes do not support ownership management or SELinux relabeling.
      hostPath: {
        // path of the directory on the host. If the path is a symlink, it will follow the link to the real path. More info: https://kubernetes.io/docs/concepts/storage/volumes#hostpath
        withPath(path): { hostPath+: { path: path } },
        // type for HostPath Volume Defaults to "" More info: https://kubernetes.io/docs/concepts/storage/volumes#hostpath
        withType(type): { hostPath+: { type: type } },
      },
      // ImageVolumeSource represents a image volume resource.
      image: {
        // Policy for pulling OCI objects. Possible values are: Always: the kubelet always attempts to pull the reference. Container creation will fail If the pull fails. Never: the kubelet never pulls the reference and only uses a local image or artifact. Container creation will fail if the reference isn't present. IfNotPresent: the kubelet pulls if the reference isn't already present on disk. Container creation will fail if the reference isn't present and the pull fails. Defaults to Always if :latest tag is specified, or IfNotPresent otherwise.
        withPullPolicy(pullPolicy): { image+: { pullPolicy: pullPolicy } },
        // Required: Image or artifact reference to be used. Behaves in the same way as pod.spec.containers[*].image. Pull secrets will be assembled in the same way as for the container image by looking up node credentials, SA image pull secrets, and pod spec image pull secrets. More info: https://kubernetes.io/docs/concepts/containers/images This field is optional to allow higher level config management to default or override container images in workload controllers like Deployments and StatefulSets.
        withReference(reference): { image+: { reference: reference } },
      },
      // Represents an ISCSI disk. ISCSI volumes can only be mounted as read/write once. ISCSI volumes support ownership management and SELinux relabeling.
      iscsi: {
        // Transforms each element using the function f.
        mapPortals(f): { iscsi+: { portals: std.map(f, super.portals) } },
        // LocalObjectReference contains enough information to let you locate the referenced object inside the same namespace.
        secretRef: {
          // Name of the referent. This field is effectively required, but due to backwards compatibility is allowed to be empty. Instances of this type with an empty value here are almost certainly wrong. More info: https://kubernetes.io/docs/concepts/overview/working-with-objects/names/#names
          withName(name): { iscsi+: { secretRef+: { name: name } } },
        },
        // chapAuthDiscovery defines whether support iSCSI Discovery CHAP authentication
        withChapAuthDiscovery(chapAuthDiscovery): { iscsi+: { chapAuthDiscovery: chapAuthDiscovery } },
        // chapAuthSession defines whether support iSCSI Session CHAP authentication
        withChapAuthSession(chapAuthSession): { iscsi+: { chapAuthSession: chapAuthSession } },
        // fsType is the filesystem type of the volume that you want to mount. Tip: Ensure that the filesystem type is supported by the host operating system. Examples: "ext4", "xfs", "ntfs". Implicitly inferred to be "ext4" if unspecified. More info: https://kubernetes.io/docs/concepts/storage/volumes#iscsi
        withFsType(fsType): { iscsi+: { fsType: fsType } },
        // initiatorName is the custom iSCSI Initiator Name. If initiatorName is specified with iscsiInterface simultaneously, new iSCSI interface <target portal>:<volume name> will be created for the connection.
        withInitiatorName(initiatorName): { iscsi+: { initiatorName: initiatorName } },
        // iqn is the target iSCSI Qualified Name.
        withIqn(iqn): { iscsi+: { iqn: iqn } },
        // iscsiInterface is the interface Name that uses an iSCSI transport. Defaults to 'default' (tcp).
        withIscsiInterface(iscsiInterface): { iscsi+: { iscsiInterface: iscsiInterface } },
        // lun represents iSCSI Target Lun number.
        withLun(lun): { iscsi+: { lun: lun } },
        // portals is the iSCSI Target Portal List. The portal is either an IP or ip_addr:port if the port is other than default (typically TCP ports 860 and 3260).
        withPortals(portals): { iscsi+: { portals: if std.isArray(v=portals) then portals else [portals] } },
        // portals is the iSCSI Target Portal List. The portal is either an IP or ip_addr:port if the port is other than default (typically TCP ports 860 and 3260).
        //
        // **Note:** This function appends passed data to existing values
        withPortalsMixin(portals): { iscsi+: { portals+: if std.isArray(v=portals) then portals else [portals] } },
        // readOnly here will force the ReadOnly setting in VolumeMounts. Defaults to false.
        withReadOnly(readOnly): { iscsi+: { readOnly: readOnly } },
        // LocalObjectReference contains enough information to let you locate the referenced object inside the same namespace.
        withSecretRef(secretRef): { iscsi+: { secretRef: secretRef } },
        // LocalObjectReference contains enough information to let you locate the referenced object inside the same namespace.
        //
        // **Note:** This function merges passed data with existing values
        withSecretRefMixin(secretRef): { iscsi+: { secretRef+: secretRef } },
        // targetPortal is iSCSI Target Portal. The Portal is either an IP or ip_addr:port if the port is other than default (typically TCP ports 860 and 3260).
        withTargetPortal(targetPortal): { iscsi+: { targetPortal: targetPortal } },
      },
      // Represents an NFS mount that lasts the lifetime of a pod. NFS volumes do not support ownership management or SELinux relabeling.
      nfs: {
        // path that is exported by the NFS server. More info: https://kubernetes.io/docs/concepts/storage/volumes#nfs
        withPath(path): { nfs+: { path: path } },
        // readOnly here will force the NFS export to be mounted with read-only permissions. Defaults to false. More info: https://kubernetes.io/docs/concepts/storage/volumes#nfs
        withReadOnly(readOnly): { nfs+: { readOnly: readOnly } },
        // server is the hostname or IP address of the NFS server. More info: https://kubernetes.io/docs/concepts/storage/volumes#nfs
        withServer(server): { nfs+: { server: server } },
      },
      // PersistentVolumeClaimVolumeSource references the user's PVC in the same namespace. This volume finds the bound PV and mounts that volume for the pod. A PersistentVolumeClaimVolumeSource is, essentially, a wrapper around another type of volume that is owned by someone else (the system).
      persistentVolumeClaim: {
        // claimName is the name of a PersistentVolumeClaim in the same namespace as the pod using this volume. More info: https://kubernetes.io/docs/concepts/storage/persistent-volumes#persistentvolumeclaims
        withClaimName(claimName): { persistentVolumeClaim+: { claimName: claimName } },
        // readOnly Will force the ReadOnly setting in VolumeMounts. Default false.
        withReadOnly(readOnly): { persistentVolumeClaim+: { readOnly: readOnly } },
      },
      // Represents a Photon Controller persistent disk resource.
      photonPersistentDisk: {
        // fsType is the filesystem type to mount. Must be a filesystem type supported by the host operating system. Ex. "ext4", "xfs", "ntfs". Implicitly inferred to be "ext4" if unspecified.
        withFsType(fsType): { photonPersistentDisk+: { fsType: fsType } },
        // pdID is the ID that identifies Photon Controller persistent disk
        withPdID(pdID): { photonPersistentDisk+: { pdID: pdID } },
      },
      // PortworxVolumeSource represents a Portworx volume resource.
      portworxVolume: {
        // fSType represents the filesystem type to mount Must be a filesystem type supported by the host operating system. Ex. "ext4", "xfs". Implicitly inferred to be "ext4" if unspecified.
        withFsType(fsType): { portworxVolume+: { fsType: fsType } },
        // readOnly defaults to false (read/write). ReadOnly here will force the ReadOnly setting in VolumeMounts.
        withReadOnly(readOnly): { portworxVolume+: { readOnly: readOnly } },
        // volumeID uniquely identifies a Portworx volume
        withVolumeID(volumeID): { portworxVolume+: { volumeID: volumeID } },
      },
      // Represents a projected volume source
      projected: {
        // Transforms each element using the function f.
        mapSources(f): { projected+: { sources: std.map(f, super.sources) } },
        // Helpers to construct a single item of `sources`.
        //
        // sources is the list of volume projections. Each entry in this list handles one source.
        sources: {
          // ClusterTrustBundleProjection describes how to select a set of ClusterTrustBundle objects and project their contents into the pod filesystem.
          clusterTrustBundle: {
            // A label selector is a label query over a set of resources. The result of matchLabels and matchExpressions are ANDed. An empty label selector matches all objects. A null label selector matches no objects.
            labelSelector: {
              // Transforms each element using the function f.
              mapMatchExpressions(f): { clusterTrustBundle+: { labelSelector+: { matchExpressions: std.map(f, super.matchExpressions) } } },
              // Helpers to construct a single item of `matchExpressions`.
              //
              // matchExpressions is a list of label selector requirements. The requirements are ANDed.
              matchExpressions: {
                // Transforms each element using the function f.
                mapValues(f): { values: std.map(f, super.values) },
                // key is the label key that the selector applies to.
                withKey(key): { key: key },
                // operator represents a key's relationship to a set of values. Valid operators are In, NotIn, Exists and DoesNotExist.
                withOperator(operator): { operator: operator },
                // values is an array of string values. If the operator is In or NotIn, the values array must be non-empty. If the operator is Exists or DoesNotExist, the values array must be empty. This array is replaced during a strategic merge patch.
                withValues(values): { values: if std.isArray(v=values) then values else [values] },
                // values is an array of string values. If the operator is In or NotIn, the values array must be non-empty. If the operator is Exists or DoesNotExist, the values array must be empty. This array is replaced during a strategic merge patch.
                //
                // **Note:** This function appends passed data to existing values
                withValuesMixin(values): { values+: if std.isArray(v=values) then values else [values] },
              },
              // matchExpressions is a list of label selector requirements. The requirements are ANDed.
              withMatchExpressions(matchExpressions): { clusterTrustBundle+: { labelSelector+: { matchExpressions: if std.isArray(v=matchExpressions) then matchExpressions else [matchExpressions] } } },
              // matchExpressions is a list of label selector requirements. The requirements are ANDed.
              //
              // **Note:** This function appends passed data to existing values
              withMatchExpressionsMixin(matchExpressions): { clusterTrustBundle+: { labelSelector+: { matchExpressions+: if std.isArray(v=matchExpressions) then matchExpressions else [matchExpressions] } } },
              // matchLabels is a map of {key,value} pairs. A single {key,value} in the matchLabels map is equivalent to an element of matchExpressions, whose key field is "key", the operator is "In", and the values array contains only "value". The requirements are ANDed.
              withMatchLabels(matchLabels): { clusterTrustBundle+: { labelSelector+: { matchLabels: matchLabels } } },
              // matchLabels is a map of {key,value} pairs. A single {key,value} in the matchLabels map is equivalent to an element of matchExpressions, whose key field is "key", the operator is "In", and the values array contains only "value". The requirements are ANDed.
              //
              // **Note:** This function merges passed data with existing values
              withMatchLabelsMixin(matchLabels): { clusterTrustBundle+: { labelSelector+: { matchLabels+: matchLabels } } },
            },
            // A label selector is a label query over a set of resources. The result of matchLabels and matchExpressions are ANDed. An empty label selector matches all objects. A null label selector matches no objects.
            withLabelSelector(labelSelector): { clusterTrustBundle+: { labelSelector: labelSelector } },
            // A label selector is a label query over a set of resources. The result of matchLabels and matchExpressions are ANDed. An empty label selector matches all objects. A null label selector matches no objects.
            //
            // **Note:** This function merges passed data with existing values
            withLabelSelectorMixin(labelSelector): { clusterTrustBundle+: { labelSelector+: labelSelector } },
            // Select a single ClusterTrustBundle by object name.  Mutually-exclusive with signerName and labelSelector.
            withName(name): { clusterTrustBundle+: { name: name } },
            // If true, don't block pod startup if the referenced ClusterTrustBundle(s) aren't available.  If using name, then the named ClusterTrustBundle is allowed not to exist.  If using signerName, then the combination of signerName and labelSelector is allowed to match zero ClusterTrustBundles.
            withOptional(optional): { clusterTrustBundle+: { optional: optional } },
            // Relative path from the volume root to write the bundle.
            withPath(path): { clusterTrustBundle+: { path: path } },
            // Select all ClusterTrustBundles that match this signer name. Mutually-exclusive with name.  The contents of all selected ClusterTrustBundles will be unified and deduplicated.
            withSignerName(signerName): { clusterTrustBundle+: { signerName: signerName } },
          },
          // Adapts a ConfigMap into a projected volume.
          //
          // The contents of the target ConfigMap's Data field will be presented in a projected volume as files using the keys in the Data field as the file names, unless the items element is populated with specific mappings of keys to paths. Note that this is identical to a configmap volume source without the default mode.
          configMap: {
            // Helpers to construct a single item of `items`.
            //
            // items if unspecified, each key-value pair in the Data field of the referenced ConfigMap will be projected into the volume as a file whose name is the key and content is the value. If specified, the listed keys will be projected into the specified paths, and unlisted keys will not be present. If a key is specified which is not present in the ConfigMap, the volume setup will error unless it is marked optional. Paths must be relative and may not contain the '..' path or start with '..'.
            items: {
              // key is the key to project.
              withKey(key): { key: key },
              // mode is Optional: mode bits used to set permissions on this file. Must be an octal value between 0000 and 0777 or a decimal value between 0 and 511. YAML accepts both octal and decimal values, JSON requires decimal values for mode bits. If not specified, the volume defaultMode will be used. This might be in conflict with other options that affect the file mode, like fsGroup, and the result can be other mode bits set.
              withMode(mode): { mode: mode },
              // path is the relative path of the file to map the key to. May not be an absolute path. May not contain the path element '..'. May not start with the string '..'.
              withPath(path): { path: path },
            },
            // Transforms each element using the function f.
            mapItems(f): { configMap+: { items: std.map(f, super.items) } },
            // items if unspecified, each key-value pair in the Data field of the referenced ConfigMap will be projected into the volume as a file whose name is the key and content is the value. If specified, the listed keys will be projected into the specified paths, and unlisted keys will not be present. If a key is specified which is not present in the ConfigMap, the volume setup will error unless it is marked optional. Paths must be relative and may not contain the '..' path or start with '..'.
            withItems(items): { configMap+: { items: if std.isArray(v=items) then items else [items] } },
            // items if unspecified, each key-value pair in the Data field of the referenced ConfigMap will be projected into the volume as a file whose name is the key and content is the value. If specified, the listed keys will be projected into the specified paths, and unlisted keys will not be present. If a key is specified which is not present in the ConfigMap, the volume setup will error unless it is marked optional. Paths must be relative and may not contain the '..' path or start with '..'.
            //
            // **Note:** This function appends passed data to existing values
            withItemsMixin(items): { configMap+: { items+: if std.isArray(v=items) then items else [items] } },
            // Name of the referent. This field is effectively required, but due to backwards compatibility is allowed to be empty. Instances of this type with an empty value here are almost certainly wrong. More info: https://kubernetes.io/docs/concepts/overview/working-with-objects/names/#names
            withName(name): { configMap+: { name: name } },
            // optional specify whether the ConfigMap or its keys must be defined
            withOptional(optional): { configMap+: { optional: optional } },
          },
          // Represents downward API info for projecting into a projected volume. Note that this is identical to a downwardAPI volume source without the default mode.
          downwardAPI: {
            // Helpers to construct a single item of `items`.
            //
            // Items is a list of DownwardAPIVolume file
            items: {
              // ObjectFieldSelector selects an APIVersioned field of an object.
              fieldRef: {
                // Version of the schema the FieldPath is written in terms of, defaults to "v1".
                withApiVersion(apiVersion): { fieldRef+: { apiVersion: apiVersion } },
                // Path of the field to select in the specified API version.
                withFieldPath(fieldPath): { fieldRef+: { fieldPath: fieldPath } },
              },
              // ResourceFieldSelector represents container resources (cpu, memory) and their output format
              resourceFieldRef: {
                // Container name: required for volumes, optional for env vars
                withContainerName(containerName): { resourceFieldRef+: { containerName: containerName } },
                withDivisor(divisor): { resourceFieldRef+: { divisor: divisor } },
                // Required: resource to select
                withResource(resource): { resourceFieldRef+: { resource: resource } },
              },
              // ObjectFieldSelector selects an APIVersioned field of an object.
              withFieldRef(fieldRef): { fieldRef: fieldRef },
              // ObjectFieldSelector selects an APIVersioned field of an object.
              //
              // **Note:** This function merges passed data with existing values
              withFieldRefMixin(fieldRef): { fieldRef+: fieldRef },
              // Optional: mode bits used to set permissions on this file, must be an octal value between 0000 and 0777 or a decimal value between 0 and 511. YAML accepts both octal and decimal values, JSON requires decimal values for mode bits. If not specified, the volume defaultMode will be used. This might be in conflict with other options that affect the file mode, like fsGroup, and the result can be other mode bits set.
              withMode(mode): { mode: mode },
              // Required: Path is  the relative path name of the file to be created. Must not be absolute or contain the '..' path. Must be utf-8 encoded. The first item of the relative path must not start with '..'
              withPath(path): { path: path },
              // ResourceFieldSelector represents container resources (cpu, memory) and their output format
              withResourceFieldRef(resourceFieldRef): { resourceFieldRef: resourceFieldRef },
              // ResourceFieldSelector represents container resources (cpu, memory) and their output format
              //
              // **Note:** This function merges passed data with existing values
              withResourceFieldRefMixin(resourceFieldRef): { resourceFieldRef+: resourceFieldRef },
            },
            // Transforms each element using the function f.
            mapItems(f): { downwardAPI+: { items: std.map(f, super.items) } },
            // Items is a list of DownwardAPIVolume file
            withItems(items): { downwardAPI+: { items: if std.isArray(v=items) then items else [items] } },
            // Items is a list of DownwardAPIVolume file
            //
            // **Note:** This function appends passed data to existing values
            withItemsMixin(items): { downwardAPI+: { items+: if std.isArray(v=items) then items else [items] } },
          },
          // Adapts a secret into a projected volume.
          //
          // The contents of the target Secret's Data field will be presented in a projected volume as files using the keys in the Data field as the file names. Note that this is identical to a secret volume source without the default mode.
          secret: {
            // Helpers to construct a single item of `items`.
            //
            // items if unspecified, each key-value pair in the Data field of the referenced Secret will be projected into the volume as a file whose name is the key and content is the value. If specified, the listed keys will be projected into the specified paths, and unlisted keys will not be present. If a key is specified which is not present in the Secret, the volume setup will error unless it is marked optional. Paths must be relative and may not contain the '..' path or start with '..'.
            items: {
              // key is the key to project.
              withKey(key): { key: key },
              // mode is Optional: mode bits used to set permissions on this file. Must be an octal value between 0000 and 0777 or a decimal value between 0 and 511. YAML accepts both octal and decimal values, JSON requires decimal values for mode bits. If not specified, the volume defaultMode will be used. This might be in conflict with other options that affect the file mode, like fsGroup, and the result can be other mode bits set.
              withMode(mode): { mode: mode },
              // path is the relative path of the file to map the key to. May not be an absolute path. May not contain the path element '..'. May not start with the string '..'.
              withPath(path): { path: path },
            },
            // Transforms each element using the function f.
            mapItems(f): { secret+: { items: std.map(f, super.items) } },
            // items if unspecified, each key-value pair in the Data field of the referenced Secret will be projected into the volume as a file whose name is the key and content is the value. If specified, the listed keys will be projected into the specified paths, and unlisted keys will not be present. If a key is specified which is not present in the Secret, the volume setup will error unless it is marked optional. Paths must be relative and may not contain the '..' path or start with '..'.
            withItems(items): { secret+: { items: if std.isArray(v=items) then items else [items] } },
            // items if unspecified, each key-value pair in the Data field of the referenced Secret will be projected into the volume as a file whose name is the key and content is the value. If specified, the listed keys will be projected into the specified paths, and unlisted keys will not be present. If a key is specified which is not present in the Secret, the volume setup will error unless it is marked optional. Paths must be relative and may not contain the '..' path or start with '..'.
            //
            // **Note:** This function appends passed data to existing values
            withItemsMixin(items): { secret+: { items+: if std.isArray(v=items) then items else [items] } },
            // Name of the referent. This field is effectively required, but due to backwards compatibility is allowed to be empty. Instances of this type with an empty value here are almost certainly wrong. More info: https://kubernetes.io/docs/concepts/overview/working-with-objects/names/#names
            withName(name): { secret+: { name: name } },
            // optional field specify whether the Secret or its key must be defined
            withOptional(optional): { secret+: { optional: optional } },
          },
          // ServiceAccountTokenProjection represents a projected service account token volume. This projection can be used to insert a service account token into the pods runtime filesystem for use against APIs (Kubernetes API Server or otherwise).
          serviceAccountToken: {
            // audience is the intended audience of the token. A recipient of a token must identify itself with an identifier specified in the audience of the token, and otherwise should reject the token. The audience defaults to the identifier of the apiserver.
            withAudience(audience): { serviceAccountToken+: { audience: audience } },
            // expirationSeconds is the requested duration of validity of the service account token. As the token approaches expiration, the kubelet volume plugin will proactively rotate the service account token. The kubelet will start trying to rotate the token if the token is older than 80 percent of its time to live or if the token is older than 24 hours.Defaults to 1 hour and must be at least 10 minutes.
            withExpirationSeconds(expirationSeconds): { serviceAccountToken+: { expirationSeconds: expirationSeconds } },
            // path is the path relative to the mount point of the file to project the token into.
            withPath(path): { serviceAccountToken+: { path: path } },
          },
          // ClusterTrustBundleProjection describes how to select a set of ClusterTrustBundle objects and project their contents into the pod filesystem.
          withClusterTrustBundle(clusterTrustBundle): { clusterTrustBundle: clusterTrustBundle },
          // ClusterTrustBundleProjection describes how to select a set of ClusterTrustBundle objects and project their contents into the pod filesystem.
          //
          // **Note:** This function merges passed data with existing values
          withClusterTrustBundleMixin(clusterTrustBundle): { clusterTrustBundle+: clusterTrustBundle },
          // Adapts a ConfigMap into a projected volume.
          //
          // The contents of the target ConfigMap's Data field will be presented in a projected volume as files using the keys in the Data field as the file names, unless the items element is populated with specific mappings of keys to paths. Note that this is identical to a configmap volume source without the default mode.
          withConfigMap(configMap): { configMap: configMap },
          // Adapts a ConfigMap into a projected volume.
          //
          // The contents of the target ConfigMap's Data field will be presented in a projected volume as files using the keys in the Data field as the file names, unless the items element is populated with specific mappings of keys to paths. Note that this is identical to a configmap volume source without the default mode.
          //
          // **Note:** This function merges passed data with existing values
          withConfigMapMixin(configMap): { configMap+: configMap },
          // Represents downward API info for projecting into a projected volume. Note that this is identical to a downwardAPI volume source without the default mode.
          withDownwardAPI(downwardAPI): { downwardAPI: downwardAPI },
          // Represents downward API info for projecting into a projected volume. Note that this is identical to a downwardAPI volume source without the default mode.
          //
          // **Note:** This function merges passed data with existing values
          withDownwardAPIMixin(downwardAPI): { downwardAPI+: downwardAPI },
          // Adapts a secret into a projected volume.
          //
          // The contents of the target Secret's Data field will be presented in a projected volume as files using the keys in the Data field as the file names. Note that this is identical to a secret volume source without the default mode.
          withSecret(secret): { secret: secret },
          // Adapts a secret into a projected volume.
          //
          // The contents of the target Secret's Data field will be presented in a projected volume as files using the keys in the Data field as the file names. Note that this is identical to a secret volume source without the default mode.
          //
          // **Note:** This function merges passed data with existing values
          withSecretMixin(secret): { secret+: secret },
          // ServiceAccountTokenProjection represents a projected service account token volume. This projection can be used to insert a service account token into the pods runtime filesystem for use against APIs (Kubernetes API Server or otherwise).
          withServiceAccountToken(serviceAccountToken): { serviceAccountToken: serviceAccountToken },
          // ServiceAccountTokenProjection represents a projected service account token volume. This projection can be used to insert a service account token into the pods runtime filesystem for use against APIs (Kubernetes API Server or otherwise).
          //
          // **Note:** This function merges passed data with existing values
          withServiceAccountTokenMixin(serviceAccountToken): { serviceAccountToken+: serviceAccountToken },
        },
        // defaultMode are the mode bits used to set permissions on created files by default. Must be an octal value between 0000 and 0777 or a decimal value between 0 and 511. YAML accepts both octal and decimal values, JSON requires decimal values for mode bits. Directories within the path are not affected by this setting. This might be in conflict with other options that affect the file mode, like fsGroup, and the result can be other mode bits set.
        withDefaultMode(defaultMode): { projected+: { defaultMode: defaultMode } },
        // sources is the list of volume projections. Each entry in this list handles one source.
        withSources(sources): { projected+: { sources: if std.isArray(v=sources) then sources else [sources] } },
        // sources is the list of volume projections. Each entry in this list handles one source.
        //
        // **Note:** This function appends passed data to existing values
        withSourcesMixin(sources): { projected+: { sources+: if std.isArray(v=sources) then sources else [sources] } },
      },
      // Represents a Quobyte mount that lasts the lifetime of a pod. Quobyte volumes do not support ownership management or SELinux relabeling.
      quobyte: {
        // group to map volume access to Default is no group
        withGroup(group): { quobyte+: { group: group } },
        // readOnly here will force the Quobyte volume to be mounted with read-only permissions. Defaults to false.
        withReadOnly(readOnly): { quobyte+: { readOnly: readOnly } },
        // registry represents a single or multiple Quobyte Registry services specified as a string as host:port pair (multiple entries are separated with commas) which acts as the central registry for volumes
        withRegistry(registry): { quobyte+: { registry: registry } },
        // tenant owning the given Quobyte volume in the Backend Used with dynamically provisioned Quobyte volumes, value is set by the plugin
        withTenant(tenant): { quobyte+: { tenant: tenant } },
        // user to map volume access to Defaults to serivceaccount user
        withUser(user): { quobyte+: { user: user } },
        // volume is a string that references an already created Quobyte volume by name.
        withVolume(volume): { quobyte+: { volume: volume } },
      },
      // Represents a Rados Block Device mount that lasts the lifetime of a pod. RBD volumes support ownership management and SELinux relabeling.
      rbd: {
        // Transforms each element using the function f.
        mapMonitors(f): { rbd+: { monitors: std.map(f, super.monitors) } },
        // LocalObjectReference contains enough information to let you locate the referenced object inside the same namespace.
        secretRef: {
          // Name of the referent. This field is effectively required, but due to backwards compatibility is allowed to be empty. Instances of this type with an empty value here are almost certainly wrong. More info: https://kubernetes.io/docs/concepts/overview/working-with-objects/names/#names
          withName(name): { rbd+: { secretRef+: { name: name } } },
        },
        // fsType is the filesystem type of the volume that you want to mount. Tip: Ensure that the filesystem type is supported by the host operating system. Examples: "ext4", "xfs", "ntfs". Implicitly inferred to be "ext4" if unspecified. More info: https://kubernetes.io/docs/concepts/storage/volumes#rbd
        withFsType(fsType): { rbd+: { fsType: fsType } },
        // image is the rados image name. More info: https://examples.k8s.io/volumes/rbd/README.md#how-to-use-it
        withImage(image): { rbd+: { image: image } },
        // keyring is the path to key ring for RBDUser. Default is /etc/ceph/keyring. More info: https://examples.k8s.io/volumes/rbd/README.md#how-to-use-it
        withKeyring(keyring): { rbd+: { keyring: keyring } },
        // monitors is a collection of Ceph monitors. More info: https://examples.k8s.io/volumes/rbd/README.md#how-to-use-it
        withMonitors(monitors): { rbd+: { monitors: if std.isArray(v=monitors) then monitors else [monitors] } },
        // monitors is a collection of Ceph monitors. More info: https://examples.k8s.io/volumes/rbd/README.md#how-to-use-it
        //
        // **Note:** This function appends passed data to existing values
        withMonitorsMixin(monitors): { rbd+: { monitors+: if std.isArray(v=monitors) then monitors else [monitors] } },
        // pool is the rados pool name. Default is rbd. More info: https://examples.k8s.io/volumes/rbd/README.md#how-to-use-it
        withPool(pool): { rbd+: { pool: pool } },
        // readOnly here will force the ReadOnly setting in VolumeMounts. Defaults to false. More info: https://examples.k8s.io/volumes/rbd/README.md#how-to-use-it
        withReadOnly(readOnly): { rbd+: { readOnly: readOnly } },
        // LocalObjectReference contains enough information to let you locate the referenced object inside the same namespace.
        withSecretRef(secretRef): { rbd+: { secretRef: secretRef } },
        // LocalObjectReference contains enough information to let you locate the referenced object inside the same namespace.
        //
        // **Note:** This function merges passed data with existing values
        withSecretRefMixin(secretRef): { rbd+: { secretRef+: secretRef } },
        // user is the rados user name. Default is admin. More info: https://examples.k8s.io/volumes/rbd/README.md#how-to-use-it
        withUser(user): { rbd+: { user: user } },
      },
      // ScaleIOVolumeSource represents a persistent ScaleIO volume
      scaleIO: {
        // LocalObjectReference contains enough information to let you locate the referenced object inside the same namespace.
        secretRef: {
          // Name of the referent. This field is effectively required, but due to backwards compatibility is allowed to be empty. Instances of this type with an empty value here are almost certainly wrong. More info: https://kubernetes.io/docs/concepts/overview/working-with-objects/names/#names
          withName(name): { scaleIO+: { secretRef+: { name: name } } },
        },
        // fsType is the filesystem type to mount. Must be a filesystem type supported by the host operating system. Ex. "ext4", "xfs", "ntfs". Default is "xfs".
        withFsType(fsType): { scaleIO+: { fsType: fsType } },
        // gateway is the host address of the ScaleIO API Gateway.
        withGateway(gateway): { scaleIO+: { gateway: gateway } },
        // protectionDomain is the name of the ScaleIO Protection Domain for the configured storage.
        withProtectionDomain(protectionDomain): { scaleIO+: { protectionDomain: protectionDomain } },
        // readOnly Defaults to false (read/write). ReadOnly here will force the ReadOnly setting in VolumeMounts.
        withReadOnly(readOnly): { scaleIO+: { readOnly: readOnly } },
        // LocalObjectReference contains enough information to let you locate the referenced object inside the same namespace.
        withSecretRef(secretRef): { scaleIO+: { secretRef: secretRef } },
        // LocalObjectReference contains enough information to let you locate the referenced object inside the same namespace.
        //
        // **Note:** This function merges passed data with existing values
        withSecretRefMixin(secretRef): { scaleIO+: { secretRef+: secretRef } },
        // sslEnabled Flag enable/disable SSL communication with Gateway, default false
        withSslEnabled(sslEnabled): { scaleIO+: { sslEnabled: sslEnabled } },
        // storageMode indicates whether the storage for a volume should be ThickProvisioned or ThinProvisioned. Default is ThinProvisioned.
        withStorageMode(storageMode): { scaleIO+: { storageMode: storageMode } },
        // storagePool is the ScaleIO Storage Pool associated with the protection domain.
        withStoragePool(storagePool): { scaleIO+: { storagePool: storagePool } },
        // system is the name of the storage system as configured in ScaleIO.
        withSystem(system): { scaleIO+: { system: system } },
        // volumeName is the name of a volume already created in the ScaleIO system that is associated with this volume source.
        withVolumeName(volumeName): { scaleIO+: { volumeName: volumeName } },
      },
      // Adapts a Secret into a volume.
      //
      // The contents of the target Secret's Data field will be presented in a volume as files using the keys in the Data field as the file names. Secret volumes support ownership management and SELinux relabeling.
      secret: {
        // Helpers to construct a single item of `items`.
        //
        // items If unspecified, each key-value pair in the Data field of the referenced Secret will be projected into the volume as a file whose name is the key and content is the value. If specified, the listed keys will be projected into the specified paths, and unlisted keys will not be present. If a key is specified which is not present in the Secret, the volume setup will error unless it is marked optional. Paths must be relative and may not contain the '..' path or start with '..'.
        items: {
          // key is the key to project.
          withKey(key): { key: key },
          // mode is Optional: mode bits used to set permissions on this file. Must be an octal value between 0000 and 0777 or a decimal value between 0 and 511. YAML accepts both octal and decimal values, JSON requires decimal values for mode bits. If not specified, the volume defaultMode will be used. This might be in conflict with other options that affect the file mode, like fsGroup, and the result can be other mode bits set.
          withMode(mode): { mode: mode },
          // path is the relative path of the file to map the key to. May not be an absolute path. May not contain the path element '..'. May not start with the string '..'.
          withPath(path): { path: path },
        },
        // Transforms each element using the function f.
        mapItems(f): { secret+: { items: std.map(f, super.items) } },
        // defaultMode is Optional: mode bits used to set permissions on created files by default. Must be an octal value between 0000 and 0777 or a decimal value between 0 and 511. YAML accepts both octal and decimal values, JSON requires decimal values for mode bits. Defaults to 0644. Directories within the path are not affected by this setting. This might be in conflict with other options that affect the file mode, like fsGroup, and the result can be other mode bits set.
        withDefaultMode(defaultMode): { secret+: { defaultMode: defaultMode } },
        // items If unspecified, each key-value pair in the Data field of the referenced Secret will be projected into the volume as a file whose name is the key and content is the value. If specified, the listed keys will be projected into the specified paths, and unlisted keys will not be present. If a key is specified which is not present in the Secret, the volume setup will error unless it is marked optional. Paths must be relative and may not contain the '..' path or start with '..'.
        withItems(items): { secret+: { items: if std.isArray(v=items) then items else [items] } },
        // items If unspecified, each key-value pair in the Data field of the referenced Secret will be projected into the volume as a file whose name is the key and content is the value. If specified, the listed keys will be projected into the specified paths, and unlisted keys will not be present. If a key is specified which is not present in the Secret, the volume setup will error unless it is marked optional. Paths must be relative and may not contain the '..' path or start with '..'.
        //
        // **Note:** This function appends passed data to existing values
        withItemsMixin(items): { secret+: { items+: if std.isArray(v=items) then items else [items] } },
        // optional field specify whether the Secret or its keys must be defined
        withOptional(optional): { secret+: { optional: optional } },
        // secretName is the name of the secret in the pod's namespace to use. More info: https://kubernetes.io/docs/concepts/storage/volumes#secret
        withSecretName(secretName): { secret+: { secretName: secretName } },
      },
      // Represents a StorageOS persistent volume resource.
      storageos: {
        // LocalObjectReference contains enough information to let you locate the referenced object inside the same namespace.
        secretRef: {
          // Name of the referent. This field is effectively required, but due to backwards compatibility is allowed to be empty. Instances of this type with an empty value here are almost certainly wrong. More info: https://kubernetes.io/docs/concepts/overview/working-with-objects/names/#names
          withName(name): { storageos+: { secretRef+: { name: name } } },
        },
        // fsType is the filesystem type to mount. Must be a filesystem type supported by the host operating system. Ex. "ext4", "xfs", "ntfs". Implicitly inferred to be "ext4" if unspecified.
        withFsType(fsType): { storageos+: { fsType: fsType } },
        // readOnly defaults to false (read/write). ReadOnly here will force the ReadOnly setting in VolumeMounts.
        withReadOnly(readOnly): { storageos+: { readOnly: readOnly } },
        // LocalObjectReference contains enough information to let you locate the referenced object inside the same namespace.
        withSecretRef(secretRef): { storageos+: { secretRef: secretRef } },
        // LocalObjectReference contains enough information to let you locate the referenced object inside the same namespace.
        //
        // **Note:** This function merges passed data with existing values
        withSecretRefMixin(secretRef): { storageos+: { secretRef+: secretRef } },
        // volumeName is the human-readable name of the StorageOS volume.  Volume names are only unique within a namespace.
        withVolumeName(volumeName): { storageos+: { volumeName: volumeName } },
        // volumeNamespace specifies the scope of the volume within StorageOS.  If no namespace is specified then the Pod's namespace will be used.  This allows the Kubernetes name scoping to be mirrored within StorageOS for tighter integration. Set VolumeName to any name to override the default behaviour. Set to "default" if you are not using namespaces within StorageOS. Namespaces that do not pre-exist within StorageOS will be created.
        withVolumeNamespace(volumeNamespace): { storageos+: { volumeNamespace: volumeNamespace } },
      },
      // Represents a vSphere volume resource.
      vsphereVolume: {
        // fsType is filesystem type to mount. Must be a filesystem type supported by the host operating system. Ex. "ext4", "xfs", "ntfs". Implicitly inferred to be "ext4" if unspecified.
        withFsType(fsType): { vsphereVolume+: { fsType: fsType } },
        // storagePolicyID is the storage Policy Based Management (SPBM) profile ID associated with the StoragePolicyName.
        withStoragePolicyID(storagePolicyID): { vsphereVolume+: { storagePolicyID: storagePolicyID } },
        // storagePolicyName is the storage Policy Based Management (SPBM) profile name.
        withStoragePolicyName(storagePolicyName): { vsphereVolume+: { storagePolicyName: storagePolicyName } },
        // volumePath is the path that identifies vSphere volume vmdk
        withVolumePath(volumePath): { vsphereVolume+: { volumePath: volumePath } },
      },
      // Represents a Persistent Disk resource in AWS.
      //
      // An AWS EBS disk must exist before mounting to a container. The disk must also be in the same AWS zone as the kubelet. An AWS EBS disk can only be mounted as read/write once. AWS EBS volumes support ownership management and SELinux relabeling.
      withAwsElasticBlockStore(awsElasticBlockStore): { awsElasticBlockStore: awsElasticBlockStore },
      // Represents a Persistent Disk resource in AWS.
      //
      // An AWS EBS disk must exist before mounting to a container. The disk must also be in the same AWS zone as the kubelet. An AWS EBS disk can only be mounted as read/write once. AWS EBS volumes support ownership management and SELinux relabeling.
      //
      // **Note:** This function merges passed data with existing values
      withAwsElasticBlockStoreMixin(awsElasticBlockStore): { awsElasticBlockStore+: awsElasticBlockStore },
      // AzureDisk represents an Azure Data Disk mount on the host and bind mount to the pod.
      withAzureDisk(azureDisk): { azureDisk: azureDisk },
      // AzureDisk represents an Azure Data Disk mount on the host and bind mount to the pod.
      //
      // **Note:** This function merges passed data with existing values
      withAzureDiskMixin(azureDisk): { azureDisk+: azureDisk },
      // AzureFile represents an Azure File Service mount on the host and bind mount to the pod.
      withAzureFile(azureFile): { azureFile: azureFile },
      // AzureFile represents an Azure File Service mount on the host and bind mount to the pod.
      //
      // **Note:** This function merges passed data with existing values
      withAzureFileMixin(azureFile): { azureFile+: azureFile },
      // Represents a Ceph Filesystem mount that lasts the lifetime of a pod Cephfs volumes do not support ownership management or SELinux relabeling.
      withCephfs(cephfs): { cephfs: cephfs },
      // Represents a Ceph Filesystem mount that lasts the lifetime of a pod Cephfs volumes do not support ownership management or SELinux relabeling.
      //
      // **Note:** This function merges passed data with existing values
      withCephfsMixin(cephfs): { cephfs+: cephfs },
      // Represents a cinder volume resource in Openstack. A Cinder volume must exist before mounting to a container. The volume must also be in the same region as the kubelet. Cinder volumes support ownership management and SELinux relabeling.
      withCinder(cinder): { cinder: cinder },
      // Represents a cinder volume resource in Openstack. A Cinder volume must exist before mounting to a container. The volume must also be in the same region as the kubelet. Cinder volumes support ownership management and SELinux relabeling.
      //
      // **Note:** This function merges passed data with existing values
      withCinderMixin(cinder): { cinder+: cinder },
      // Adapts a ConfigMap into a volume.
      //
      // The contents of the target ConfigMap's Data field will be presented in a volume as files using the keys in the Data field as the file names, unless the items element is populated with specific mappings of keys to paths. ConfigMap volumes support ownership management and SELinux relabeling.
      withConfigMap(configMap): { configMap: configMap },
      // Adapts a ConfigMap into a volume.
      //
      // The contents of the target ConfigMap's Data field will be presented in a volume as files using the keys in the Data field as the file names, unless the items element is populated with specific mappings of keys to paths. ConfigMap volumes support ownership management and SELinux relabeling.
      //
      // **Note:** This function merges passed data with existing values
      withConfigMapMixin(configMap): { configMap+: configMap },
      // Represents a source location of a volume to mount, managed by an external CSI driver
      withCsi(csi): { csi: csi },
      // Represents a source location of a volume to mount, managed by an external CSI driver
      //
      // **Note:** This function merges passed data with existing values
      withCsiMixin(csi): { csi+: csi },
      // DownwardAPIVolumeSource represents a volume containing downward API info. Downward API volumes support ownership management and SELinux relabeling.
      withDownwardAPI(downwardAPI): { downwardAPI: downwardAPI },
      // DownwardAPIVolumeSource represents a volume containing downward API info. Downward API volumes support ownership management and SELinux relabeling.
      //
      // **Note:** This function merges passed data with existing values
      withDownwardAPIMixin(downwardAPI): { downwardAPI+: downwardAPI },
      // Represents an empty directory for a pod. Empty directory volumes support ownership management and SELinux relabeling.
      withEmptyDir(emptyDir): { emptyDir: emptyDir },
      // Represents an empty directory for a pod. Empty directory volumes support ownership management and SELinux relabeling.
      //
      // **Note:** This function merges passed data with existing values
      withEmptyDirMixin(emptyDir): { emptyDir+: emptyDir },
      // Represents an ephemeral volume that is handled by a normal storage driver.
      withEphemeral(ephemeral): { ephemeral: ephemeral },
      // Represents an ephemeral volume that is handled by a normal storage driver.
      //
      // **Note:** This function merges passed data with existing values
      withEphemeralMixin(ephemeral): { ephemeral+: ephemeral },
      // Represents a Fibre Channel volume. Fibre Channel volumes can only be mounted as read/write once. Fibre Channel volumes support ownership management and SELinux relabeling.
      withFc(fc): { fc: fc },
      // Represents a Fibre Channel volume. Fibre Channel volumes can only be mounted as read/write once. Fibre Channel volumes support ownership management and SELinux relabeling.
      //
      // **Note:** This function merges passed data with existing values
      withFcMixin(fc): { fc+: fc },
      // FlexVolume represents a generic volume resource that is provisioned/attached using an exec based plugin.
      withFlexVolume(flexVolume): { flexVolume: flexVolume },
      // FlexVolume represents a generic volume resource that is provisioned/attached using an exec based plugin.
      //
      // **Note:** This function merges passed data with existing values
      withFlexVolumeMixin(flexVolume): { flexVolume+: flexVolume },
      // Represents a Flocker volume mounted by the Flocker agent. One and only one of datasetName and datasetUUID should be set. Flocker volumes do not support ownership management or SELinux relabeling.
      withFlocker(flocker): { flocker: flocker },
      // Represents a Flocker volume mounted by the Flocker agent. One and only one of datasetName and datasetUUID should be set. Flocker volumes do not support ownership management or SELinux relabeling.
      //
      // **Note:** This function merges passed data with existing values
      withFlockerMixin(flocker): { flocker+: flocker },
      // Represents a Persistent Disk resource in Google Compute Engine.
      //
      // A GCE PD must exist before mounting to a container. The disk must also be in the same GCE project and zone as the kubelet. A GCE PD can only be mounted as read/write once or read-only many times. GCE PDs support ownership management and SELinux relabeling.
      withGcePersistentDisk(gcePersistentDisk): { gcePersistentDisk: gcePersistentDisk },
      // Represents a Persistent Disk resource in Google Compute Engine.
      //
      // A GCE PD must exist before mounting to a container. The disk must also be in the same GCE project and zone as the kubelet. A GCE PD can only be mounted as read/write once or read-only many times. GCE PDs support ownership management and SELinux relabeling.
      //
      // **Note:** This function merges passed data with existing values
      withGcePersistentDiskMixin(gcePersistentDisk): { gcePersistentDisk+: gcePersistentDisk },
      // Represents a volume that is populated with the contents of a git repository. Git repo volumes do not support ownership management. Git repo volumes support SELinux relabeling.
      //
      // DEPRECATED: GitRepo is deprecated. To provision a container with a git repo, mount an EmptyDir into an InitContainer that clones the repo using git, then mount the EmptyDir into the Pod's container.
      withGitRepo(gitRepo): { gitRepo: gitRepo },
      // Represents a volume that is populated with the contents of a git repository. Git repo volumes do not support ownership management. Git repo volumes support SELinux relabeling.
      //
      // DEPRECATED: GitRepo is deprecated. To provision a container with a git repo, mount an EmptyDir into an InitContainer that clones the repo using git, then mount the EmptyDir into the Pod's container.
      //
      // **Note:** This function merges passed data with existing values
      withGitRepoMixin(gitRepo): { gitRepo+: gitRepo },
      // Represents a Glusterfs mount that lasts the lifetime of a pod. Glusterfs volumes do not support ownership management or SELinux relabeling.
      withGlusterfs(glusterfs): { glusterfs: glusterfs },
      // Represents a Glusterfs mount that lasts the lifetime of a pod. Glusterfs volumes do not support ownership management or SELinux relabeling.
      //
      // **Note:** This function merges passed data with existing values
      withGlusterfsMixin(glusterfs): { glusterfs+: glusterfs },
      // Represents a host path mapped into a pod. Host path volumes do not support ownership management or SELinux relabeling.
      withHostPath(hostPath): { hostPath: hostPath },
      // Represents a host path mapped into a pod. Host path volumes do not support ownership management or SELinux relabeling.
      //
      // **Note:** This function merges passed data with existing values
      withHostPathMixin(hostPath): { hostPath+: hostPath },
      // ImageVolumeSource represents a image volume resource.
      withImage(image): { image: image },
      // ImageVolumeSource represents a image volume resource.
      //
      // **Note:** This function merges passed data with existing values
      withImageMixin(image): { image+: image },
      // Represents an ISCSI disk. ISCSI volumes can only be mounted as read/write once. ISCSI volumes support ownership management and SELinux relabeling.
      withIscsi(iscsi): { iscsi: iscsi },
      // Represents an ISCSI disk. ISCSI volumes can only be mounted as read/write once. ISCSI volumes support ownership management and SELinux relabeling.
      //
      // **Note:** This function merges passed data with existing values
      withIscsiMixin(iscsi): { iscsi+: iscsi },
      // name of the volume. Must be a DNS_LABEL and unique within the pod. More info: https://kubernetes.io/docs/concepts/overview/working-with-objects/names/#names
      withName(name): { name: name },
      // Represents an NFS mount that lasts the lifetime of a pod. NFS volumes do not support ownership management or SELinux relabeling.
      withNfs(nfs): { nfs: nfs },
      // Represents an NFS mount that lasts the lifetime of a pod. NFS volumes do not support ownership management or SELinux relabeling.
      //
      // **Note:** This function merges passed data with existing values
      withNfsMixin(nfs): { nfs+: nfs },
      // PersistentVolumeClaimVolumeSource references the user's PVC in the same namespace. This volume finds the bound PV and mounts that volume for the pod. A PersistentVolumeClaimVolumeSource is, essentially, a wrapper around another type of volume that is owned by someone else (the system).
      withPersistentVolumeClaim(persistentVolumeClaim): { persistentVolumeClaim: persistentVolumeClaim },
      // PersistentVolumeClaimVolumeSource references the user's PVC in the same namespace. This volume finds the bound PV and mounts that volume for the pod. A PersistentVolumeClaimVolumeSource is, essentially, a wrapper around another type of volume that is owned by someone else (the system).
      //
      // **Note:** This function merges passed data with existing values
      withPersistentVolumeClaimMixin(persistentVolumeClaim): { persistentVolumeClaim+: persistentVolumeClaim },
      // Represents a Photon Controller persistent disk resource.
      withPhotonPersistentDisk(photonPersistentDisk): { photonPersistentDisk: photonPersistentDisk },
      // Represents a Photon Controller persistent disk resource.
      //
      // **Note:** This function merges passed data with existing values
      withPhotonPersistentDiskMixin(photonPersistentDisk): { photonPersistentDisk+: photonPersistentDisk },
      // PortworxVolumeSource represents a Portworx volume resource.
      withPortworxVolume(portworxVolume): { portworxVolume: portworxVolume },
      // PortworxVolumeSource represents a Portworx volume resource.
      //
      // **Note:** This function merges passed data with existing values
      withPortworxVolumeMixin(portworxVolume): { portworxVolume+: portworxVolume },
      // Represents a projected volume source
      withProjected(projected): { projected: projected },
      // Represents a projected volume source
      //
      // **Note:** This function merges passed data with existing values
      withProjectedMixin(projected): { projected+: projected },
      // Represents a Quobyte mount that lasts the lifetime of a pod. Quobyte volumes do not support ownership management or SELinux relabeling.
      withQuobyte(quobyte): { quobyte: quobyte },
      // Represents a Quobyte mount that lasts the lifetime of a pod. Quobyte volumes do not support ownership management or SELinux relabeling.
      //
      // **Note:** This function merges passed data with existing values
      withQuobyteMixin(quobyte): { quobyte+: quobyte },
      // Represents a Rados Block Device mount that lasts the lifetime of a pod. RBD volumes support ownership management and SELinux relabeling.
      withRbd(rbd): { rbd: rbd },
      // Represents a Rados Block Device mount that lasts the lifetime of a pod. RBD volumes support ownership management and SELinux relabeling.
      //
      // **Note:** This function merges passed data with existing values
      withRbdMixin(rbd): { rbd+: rbd },
      // ScaleIOVolumeSource represents a persistent ScaleIO volume
      withScaleIO(scaleIO): { scaleIO: scaleIO },
      // ScaleIOVolumeSource represents a persistent ScaleIO volume
      //
      // **Note:** This function merges passed data with existing values
      withScaleIOMixin(scaleIO): { scaleIO+: scaleIO },
      // Adapts a Secret into a volume.
      //
      // The contents of the target Secret's Data field will be presented in a volume as files using the keys in the Data field as the file names. Secret volumes support ownership management and SELinux relabeling.
      withSecret(secret): { secret: secret },
      // Adapts a Secret into a volume.
      //
      // The contents of the target Secret's Data field will be presented in a volume as files using the keys in the Data field as the file names. Secret volumes support ownership management and SELinux relabeling.
      //
      // **Note:** This function merges passed data with existing values
      withSecretMixin(secret): { secret+: secret },
      // Represents a StorageOS persistent volume resource.
      withStorageos(storageos): { storageos: storageos },
      // Represents a StorageOS persistent volume resource.
      //
      // **Note:** This function merges passed data with existing values
      withStorageosMixin(storageos): { storageos+: storageos },
      // Represents a vSphere volume resource.
      withVsphereVolume(vsphereVolume): { vsphereVolume: vsphereVolume },
      // Represents a vSphere volume resource.
      //
      // **Note:** This function merges passed data with existing values
      withVsphereVolumeMixin(vsphereVolume): { vsphereVolume+: vsphereVolume },
    },
    // Helpers to construct a single item of `hostAliases`.
    //
    // Adding entries to a Pod's /etc/hosts file provides Pod-level override of hostname resolution when DNS and other options are not applicable: Ref: https://kubernetes.io/docs/tasks/network/customize-hosts-file-for-pods/#adding-additional-entries-with-hostaliases
    hostAliases: {
      // Transforms each element using the function f.
      mapHostnames(f): { hostnames: std.map(f, super.hostnames) },
      // Hostnames for the above IP address.
      withHostnames(hostnames): { hostnames: if std.isArray(v=hostnames) then hostnames else [hostnames] },
      // Hostnames for the above IP address.
      //
      // **Note:** This function appends passed data to existing values
      withHostnamesMixin(hostnames): { hostnames+: if std.isArray(v=hostnames) then hostnames else [hostnames] },
      // IP address of the host file entry.
      withIp(ip): { ip: ip },
    },
    // Image parameters
    image: {
      // Transforms each element using the function f.
      mapPullSecrets(f): { backstage+: { image+: { pullSecrets: std.map(f, super.pullSecrets) } } },
      // Backstage image digest: digest takes precedence over image tag
      //
      // Default: `""`
      withDigest(digest): { backstage+: { image+: { digest: digest } } },
      // Specify a imagePullPolicy.: Ref: https://kubernetes.io/docs/concepts/containers/images/#image-pull-policy
      //
      // Allowed values: `"Always"`, `"IfNotPresent"`, `"Never"`, `""`
      //
      // Default: `""`
      withPullPolicy(pullPolicy): { backstage+: { image+: { pullPolicy: pullPolicy } } },
      // Optionally specify an array of imagePullSecrets.: Ref: https://kubernetes.io/docs/tasks/configure-pod-container/pull-image-private-registry/
      //
      // Default: `[]`
      withPullSecrets(pullSecrets): { backstage+: { image+: { pullSecrets: if std.isArray(v=pullSecrets) then pullSecrets else [pullSecrets] } } },
      // Optionally specify an array of imagePullSecrets.: Ref: https://kubernetes.io/docs/tasks/configure-pod-container/pull-image-private-registry/
      //
      // Default: `[]`
      //
      // **Note:** This function appends passed data to existing values
      withPullSecretsMixin(pullSecrets): { backstage+: { image+: { pullSecrets+: if std.isArray(v=pullSecrets) then pullSecrets else [pullSecrets] } } },
      // Backstage image registry
      //
      // Default: `"ghcr.io"`
      withRegistry(registry): { backstage+: { image+: { registry: registry } } },
      // Backstage image repository
      //
      // Default: `"backstage/backstage"`
      withRepository(repository): { backstage+: { image+: { repository: repository } } },
      // Backstage image tag: Immutable tags are recommended. Defaults to the chart appVersion when empty.
      //
      // Default: `""`
      withTag(tag): { backstage+: { image+: { tag: tag } } },
    },
    // Helpers to construct a single item of `initContainers`.
    //
    // Backstage container init containers
    initContainers: {
      // Helpers to construct a single item of `env`.
      //
      // List of environment variables to set in the container. Cannot be updated.
      env: {
        // EnvVarSource represents a source for the value of an EnvVar.
        valueFrom: {
          // Selects a key from a ConfigMap.
          configMapKeyRef: {
            // The key to select.
            withKey(key): { valueFrom+: { configMapKeyRef+: { key: key } } },
            // Name of the referent. This field is effectively required, but due to backwards compatibility is allowed to be empty. Instances of this type with an empty value here are almost certainly wrong. More info: https://kubernetes.io/docs/concepts/overview/working-with-objects/names/#names
            withName(name): { valueFrom+: { configMapKeyRef+: { name: name } } },
            // Specify whether the ConfigMap or its key must be defined
            withOptional(optional): { valueFrom+: { configMapKeyRef+: { optional: optional } } },
          },
          // ObjectFieldSelector selects an APIVersioned field of an object.
          fieldRef: {
            // Version of the schema the FieldPath is written in terms of, defaults to "v1".
            withApiVersion(apiVersion): { valueFrom+: { fieldRef+: { apiVersion: apiVersion } } },
            // Path of the field to select in the specified API version.
            withFieldPath(fieldPath): { valueFrom+: { fieldRef+: { fieldPath: fieldPath } } },
          },
          // ResourceFieldSelector represents container resources (cpu, memory) and their output format
          resourceFieldRef: {
            // Container name: required for volumes, optional for env vars
            withContainerName(containerName): { valueFrom+: { resourceFieldRef+: { containerName: containerName } } },
            withDivisor(divisor): { valueFrom+: { resourceFieldRef+: { divisor: divisor } } },
            // Required: resource to select
            withResource(resource): { valueFrom+: { resourceFieldRef+: { resource: resource } } },
          },
          // SecretKeySelector selects a key of a Secret.
          secretKeyRef: {
            // The key of the secret to select from.  Must be a valid secret key.
            withKey(key): { valueFrom+: { secretKeyRef+: { key: key } } },
            // Name of the referent. This field is effectively required, but due to backwards compatibility is allowed to be empty. Instances of this type with an empty value here are almost certainly wrong. More info: https://kubernetes.io/docs/concepts/overview/working-with-objects/names/#names
            withName(name): { valueFrom+: { secretKeyRef+: { name: name } } },
            // Specify whether the Secret or its key must be defined
            withOptional(optional): { valueFrom+: { secretKeyRef+: { optional: optional } } },
          },
          // Selects a key from a ConfigMap.
          withConfigMapKeyRef(configMapKeyRef): { valueFrom+: { configMapKeyRef: configMapKeyRef } },
          // Selects a key from a ConfigMap.
          //
          // **Note:** This function merges passed data with existing values
          withConfigMapKeyRefMixin(configMapKeyRef): { valueFrom+: { configMapKeyRef+: configMapKeyRef } },
          // ObjectFieldSelector selects an APIVersioned field of an object.
          withFieldRef(fieldRef): { valueFrom+: { fieldRef: fieldRef } },
          // ObjectFieldSelector selects an APIVersioned field of an object.
          //
          // **Note:** This function merges passed data with existing values
          withFieldRefMixin(fieldRef): { valueFrom+: { fieldRef+: fieldRef } },
          // ResourceFieldSelector represents container resources (cpu, memory) and their output format
          withResourceFieldRef(resourceFieldRef): { valueFrom+: { resourceFieldRef: resourceFieldRef } },
          // ResourceFieldSelector represents container resources (cpu, memory) and their output format
          //
          // **Note:** This function merges passed data with existing values
          withResourceFieldRefMixin(resourceFieldRef): { valueFrom+: { resourceFieldRef+: resourceFieldRef } },
          // SecretKeySelector selects a key of a Secret.
          withSecretKeyRef(secretKeyRef): { valueFrom+: { secretKeyRef: secretKeyRef } },
          // SecretKeySelector selects a key of a Secret.
          //
          // **Note:** This function merges passed data with existing values
          withSecretKeyRefMixin(secretKeyRef): { valueFrom+: { secretKeyRef+: secretKeyRef } },
        },
        // Name of the environment variable. Must be a C_IDENTIFIER.
        withName(name): { name: name },
        // Variable references $(VAR_NAME) are expanded using the previously defined environment variables in the container and any service environment variables. If a variable cannot be resolved, the reference in the input string will be unchanged. Double $$ are reduced to a single $, which allows for escaping the $(VAR_NAME) syntax: i.e. "$$(VAR_NAME)" will produce the string literal "$(VAR_NAME)". Escaped references will never be expanded, regardless of whether the variable exists or not. Defaults to "".
        withValue(value): { value: value },
        // EnvVarSource represents a source for the value of an EnvVar.
        withValueFrom(valueFrom): { valueFrom: valueFrom },
        // EnvVarSource represents a source for the value of an EnvVar.
        //
        // **Note:** This function merges passed data with existing values
        withValueFromMixin(valueFrom): { valueFrom+: valueFrom },
      },
      // Helpers to construct a single item of `envFrom`.
      //
      // List of sources to populate environment variables in the container. The keys defined within a source must be a C_IDENTIFIER. All invalid keys will be reported as an event when the container is starting. When a key exists in multiple sources, the value associated with the last source will take precedence. Values defined by an Env with a duplicate key will take precedence. Cannot be updated.
      envFrom: {
        // ConfigMapEnvSource selects a ConfigMap to populate the environment variables with.
        //
        // The contents of the target ConfigMap's Data field will represent the key-value pairs as environment variables.
        configMapRef: {
          // Name of the referent. This field is effectively required, but due to backwards compatibility is allowed to be empty. Instances of this type with an empty value here are almost certainly wrong. More info: https://kubernetes.io/docs/concepts/overview/working-with-objects/names/#names
          withName(name): { configMapRef+: { name: name } },
          // Specify whether the ConfigMap must be defined
          withOptional(optional): { configMapRef+: { optional: optional } },
        },
        // SecretEnvSource selects a Secret to populate the environment variables with.
        //
        // The contents of the target Secret's Data field will represent the key-value pairs as environment variables.
        secretRef: {
          // Name of the referent. This field is effectively required, but due to backwards compatibility is allowed to be empty. Instances of this type with an empty value here are almost certainly wrong. More info: https://kubernetes.io/docs/concepts/overview/working-with-objects/names/#names
          withName(name): { secretRef+: { name: name } },
          // Specify whether the Secret must be defined
          withOptional(optional): { secretRef+: { optional: optional } },
        },
        // ConfigMapEnvSource selects a ConfigMap to populate the environment variables with.
        //
        // The contents of the target ConfigMap's Data field will represent the key-value pairs as environment variables.
        withConfigMapRef(configMapRef): { configMapRef: configMapRef },
        // ConfigMapEnvSource selects a ConfigMap to populate the environment variables with.
        //
        // The contents of the target ConfigMap's Data field will represent the key-value pairs as environment variables.
        //
        // **Note:** This function merges passed data with existing values
        withConfigMapRefMixin(configMapRef): { configMapRef+: configMapRef },
        // Optional text to prepend to the name of each environment variable. Must be a C_IDENTIFIER.
        withPrefix(prefix): { prefix: prefix },
        // SecretEnvSource selects a Secret to populate the environment variables with.
        //
        // The contents of the target Secret's Data field will represent the key-value pairs as environment variables.
        withSecretRef(secretRef): { secretRef: secretRef },
        // SecretEnvSource selects a Secret to populate the environment variables with.
        //
        // The contents of the target Secret's Data field will represent the key-value pairs as environment variables.
        //
        // **Note:** This function merges passed data with existing values
        withSecretRefMixin(secretRef): { secretRef+: secretRef },
      },
      // Lifecycle describes actions that the management system should take in response to container lifecycle events. For the PostStart and PreStop lifecycle handlers, management of the container blocks until the action is complete, unless the container process fails, in which case the handler is aborted.
      lifecycle: {
        // LifecycleHandler defines a specific action that should be taken in a lifecycle hook. One and only one of the fields, except TCPSocket must be specified.
        postStart: {
          // ExecAction describes a "run in container" action.
          exec: {
            // Transforms each element using the function f.
            mapCommand(f): { lifecycle+: { postStart+: { exec+: { command: std.map(f, super.command) } } } },
            // Command is the command line to execute inside the container, the working directory for the command  is root ('/') in the container's filesystem. The command is simply exec'd, it is not run inside a shell, so traditional shell instructions ('|', etc) won't work. To use a shell, you need to explicitly call out to that shell. Exit status of 0 is treated as live/healthy and non-zero is unhealthy.
            withCommand(command): { lifecycle+: { postStart+: { exec+: { command: if std.isArray(v=command) then command else [command] } } } },
            // Command is the command line to execute inside the container, the working directory for the command  is root ('/') in the container's filesystem. The command is simply exec'd, it is not run inside a shell, so traditional shell instructions ('|', etc) won't work. To use a shell, you need to explicitly call out to that shell. Exit status of 0 is treated as live/healthy and non-zero is unhealthy.
            //
            // **Note:** This function appends passed data to existing values
            withCommandMixin(command): { lifecycle+: { postStart+: { exec+: { command+: if std.isArray(v=command) then command else [command] } } } },
          },
          // HTTPGetAction describes an action based on HTTP Get requests.
          httpGet: {
            // Helpers to construct a single item of `httpHeaders`.
            //
            // Custom headers to set in the request. HTTP allows repeated headers.
            httpHeaders: {
              // The header field name. This will be canonicalized upon output, so case-variant names will be understood as the same header.
              withName(name): { name: name },
              // The header field value
              withValue(value): { value: value },
            },
            // Transforms each element using the function f.
            mapHttpHeaders(f): { lifecycle+: { postStart+: { httpGet+: { httpHeaders: std.map(f, super.httpHeaders) } } } },
            // Transforms the element whose `name` matches using transformFunc.
            mapHttpHeadersByName(name, transformFunc): { lifecycle+: { postStart+: { httpGet+: { httpHeaders: [if c.name == name then transformFunc(c) else c for c in super.httpHeaders] } } } },
            // Host name to connect to, defaults to the pod IP. You probably want to set "Host" in httpHeaders instead.
            withHost(host): { lifecycle+: { postStart+: { httpGet+: { host: host } } } },
            // Custom headers to set in the request. HTTP allows repeated headers.
            withHttpHeaders(httpHeaders): { lifecycle+: { postStart+: { httpGet+: { httpHeaders: if std.isArray(v=httpHeaders) then httpHeaders else [httpHeaders] } } } },
            // Custom headers to set in the request. HTTP allows repeated headers.
            //
            // **Note:** This function appends passed data to existing values
            withHttpHeadersMixin(httpHeaders): { lifecycle+: { postStart+: { httpGet+: { httpHeaders+: if std.isArray(v=httpHeaders) then httpHeaders else [httpHeaders] } } } },
            // Path to access on the HTTP server.
            withPath(path): { lifecycle+: { postStart+: { httpGet+: { path: path } } } },
            withPort(port): { lifecycle+: { postStart+: { httpGet+: { port: port } } } },
            // Scheme to use for connecting to the host. Defaults to HTTP.
            withScheme(scheme): { lifecycle+: { postStart+: { httpGet+: { scheme: scheme } } } },
          },
          // SleepAction describes a "sleep" action.
          sleep: {
            // Seconds is the number of seconds to sleep.
            withSeconds(seconds): { lifecycle+: { postStart+: { sleep+: { seconds: seconds } } } },
          },
          // TCPSocketAction describes an action based on opening a socket
          tcpSocket: {
            // Optional: Host name to connect to, defaults to the pod IP.
            withHost(host): { lifecycle+: { postStart+: { tcpSocket+: { host: host } } } },
            withPort(port): { lifecycle+: { postStart+: { tcpSocket+: { port: port } } } },
          },
          // ExecAction describes a "run in container" action.
          withExec(exec): { lifecycle+: { postStart+: { exec: exec } } },
          // ExecAction describes a "run in container" action.
          //
          // **Note:** This function merges passed data with existing values
          withExecMixin(exec): { lifecycle+: { postStart+: { exec+: exec } } },
          // HTTPGetAction describes an action based on HTTP Get requests.
          withHttpGet(httpGet): { lifecycle+: { postStart+: { httpGet: httpGet } } },
          // HTTPGetAction describes an action based on HTTP Get requests.
          //
          // **Note:** This function merges passed data with existing values
          withHttpGetMixin(httpGet): { lifecycle+: { postStart+: { httpGet+: httpGet } } },
          // SleepAction describes a "sleep" action.
          withSleep(sleep): { lifecycle+: { postStart+: { sleep: sleep } } },
          // SleepAction describes a "sleep" action.
          //
          // **Note:** This function merges passed data with existing values
          withSleepMixin(sleep): { lifecycle+: { postStart+: { sleep+: sleep } } },
          // TCPSocketAction describes an action based on opening a socket
          withTcpSocket(tcpSocket): { lifecycle+: { postStart+: { tcpSocket: tcpSocket } } },
          // TCPSocketAction describes an action based on opening a socket
          //
          // **Note:** This function merges passed data with existing values
          withTcpSocketMixin(tcpSocket): { lifecycle+: { postStart+: { tcpSocket+: tcpSocket } } },
        },
        // LifecycleHandler defines a specific action that should be taken in a lifecycle hook. One and only one of the fields, except TCPSocket must be specified.
        preStop: {
          // ExecAction describes a "run in container" action.
          exec: {
            // Transforms each element using the function f.
            mapCommand(f): { lifecycle+: { preStop+: { exec+: { command: std.map(f, super.command) } } } },
            // Command is the command line to execute inside the container, the working directory for the command  is root ('/') in the container's filesystem. The command is simply exec'd, it is not run inside a shell, so traditional shell instructions ('|', etc) won't work. To use a shell, you need to explicitly call out to that shell. Exit status of 0 is treated as live/healthy and non-zero is unhealthy.
            withCommand(command): { lifecycle+: { preStop+: { exec+: { command: if std.isArray(v=command) then command else [command] } } } },
            // Command is the command line to execute inside the container, the working directory for the command  is root ('/') in the container's filesystem. The command is simply exec'd, it is not run inside a shell, so traditional shell instructions ('|', etc) won't work. To use a shell, you need to explicitly call out to that shell. Exit status of 0 is treated as live/healthy and non-zero is unhealthy.
            //
            // **Note:** This function appends passed data to existing values
            withCommandMixin(command): { lifecycle+: { preStop+: { exec+: { command+: if std.isArray(v=command) then command else [command] } } } },
          },
          // HTTPGetAction describes an action based on HTTP Get requests.
          httpGet: {
            // Helpers to construct a single item of `httpHeaders`.
            //
            // Custom headers to set in the request. HTTP allows repeated headers.
            httpHeaders: {
              // The header field name. This will be canonicalized upon output, so case-variant names will be understood as the same header.
              withName(name): { name: name },
              // The header field value
              withValue(value): { value: value },
            },
            // Transforms each element using the function f.
            mapHttpHeaders(f): { lifecycle+: { preStop+: { httpGet+: { httpHeaders: std.map(f, super.httpHeaders) } } } },
            // Transforms the element whose `name` matches using transformFunc.
            mapHttpHeadersByName(name, transformFunc): { lifecycle+: { preStop+: { httpGet+: { httpHeaders: [if c.name == name then transformFunc(c) else c for c in super.httpHeaders] } } } },
            // Host name to connect to, defaults to the pod IP. You probably want to set "Host" in httpHeaders instead.
            withHost(host): { lifecycle+: { preStop+: { httpGet+: { host: host } } } },
            // Custom headers to set in the request. HTTP allows repeated headers.
            withHttpHeaders(httpHeaders): { lifecycle+: { preStop+: { httpGet+: { httpHeaders: if std.isArray(v=httpHeaders) then httpHeaders else [httpHeaders] } } } },
            // Custom headers to set in the request. HTTP allows repeated headers.
            //
            // **Note:** This function appends passed data to existing values
            withHttpHeadersMixin(httpHeaders): { lifecycle+: { preStop+: { httpGet+: { httpHeaders+: if std.isArray(v=httpHeaders) then httpHeaders else [httpHeaders] } } } },
            // Path to access on the HTTP server.
            withPath(path): { lifecycle+: { preStop+: { httpGet+: { path: path } } } },
            withPort(port): { lifecycle+: { preStop+: { httpGet+: { port: port } } } },
            // Scheme to use for connecting to the host. Defaults to HTTP.
            withScheme(scheme): { lifecycle+: { preStop+: { httpGet+: { scheme: scheme } } } },
          },
          // SleepAction describes a "sleep" action.
          sleep: {
            // Seconds is the number of seconds to sleep.
            withSeconds(seconds): { lifecycle+: { preStop+: { sleep+: { seconds: seconds } } } },
          },
          // TCPSocketAction describes an action based on opening a socket
          tcpSocket: {
            // Optional: Host name to connect to, defaults to the pod IP.
            withHost(host): { lifecycle+: { preStop+: { tcpSocket+: { host: host } } } },
            withPort(port): { lifecycle+: { preStop+: { tcpSocket+: { port: port } } } },
          },
          // ExecAction describes a "run in container" action.
          withExec(exec): { lifecycle+: { preStop+: { exec: exec } } },
          // ExecAction describes a "run in container" action.
          //
          // **Note:** This function merges passed data with existing values
          withExecMixin(exec): { lifecycle+: { preStop+: { exec+: exec } } },
          // HTTPGetAction describes an action based on HTTP Get requests.
          withHttpGet(httpGet): { lifecycle+: { preStop+: { httpGet: httpGet } } },
          // HTTPGetAction describes an action based on HTTP Get requests.
          //
          // **Note:** This function merges passed data with existing values
          withHttpGetMixin(httpGet): { lifecycle+: { preStop+: { httpGet+: httpGet } } },
          // SleepAction describes a "sleep" action.
          withSleep(sleep): { lifecycle+: { preStop+: { sleep: sleep } } },
          // SleepAction describes a "sleep" action.
          //
          // **Note:** This function merges passed data with existing values
          withSleepMixin(sleep): { lifecycle+: { preStop+: { sleep+: sleep } } },
          // TCPSocketAction describes an action based on opening a socket
          withTcpSocket(tcpSocket): { lifecycle+: { preStop+: { tcpSocket: tcpSocket } } },
          // TCPSocketAction describes an action based on opening a socket
          //
          // **Note:** This function merges passed data with existing values
          withTcpSocketMixin(tcpSocket): { lifecycle+: { preStop+: { tcpSocket+: tcpSocket } } },
        },
        // LifecycleHandler defines a specific action that should be taken in a lifecycle hook. One and only one of the fields, except TCPSocket must be specified.
        withPostStart(postStart): { lifecycle+: { postStart: postStart } },
        // LifecycleHandler defines a specific action that should be taken in a lifecycle hook. One and only one of the fields, except TCPSocket must be specified.
        //
        // **Note:** This function merges passed data with existing values
        withPostStartMixin(postStart): { lifecycle+: { postStart+: postStart } },
        // LifecycleHandler defines a specific action that should be taken in a lifecycle hook. One and only one of the fields, except TCPSocket must be specified.
        withPreStop(preStop): { lifecycle+: { preStop: preStop } },
        // LifecycleHandler defines a specific action that should be taken in a lifecycle hook. One and only one of the fields, except TCPSocket must be specified.
        //
        // **Note:** This function merges passed data with existing values
        withPreStopMixin(preStop): { lifecycle+: { preStop+: preStop } },
        // StopSignal defines which signal will be sent to a container when it is being stopped. If not specified, the default is defined by the container runtime in use. StopSignal can only be set for Pods with a non-empty .spec.os.name
        withStopSignal(stopSignal): { lifecycle+: { stopSignal: stopSignal } },
      },
      // Probe describes a health check to be performed against a container to determine whether it is alive or ready to receive traffic.
      livenessProbe: {
        // ExecAction describes a "run in container" action.
        exec: {
          // Transforms each element using the function f.
          mapCommand(f): { livenessProbe+: { exec+: { command: std.map(f, super.command) } } },
          // Command is the command line to execute inside the container, the working directory for the command  is root ('/') in the container's filesystem. The command is simply exec'd, it is not run inside a shell, so traditional shell instructions ('|', etc) won't work. To use a shell, you need to explicitly call out to that shell. Exit status of 0 is treated as live/healthy and non-zero is unhealthy.
          withCommand(command): { livenessProbe+: { exec+: { command: if std.isArray(v=command) then command else [command] } } },
          // Command is the command line to execute inside the container, the working directory for the command  is root ('/') in the container's filesystem. The command is simply exec'd, it is not run inside a shell, so traditional shell instructions ('|', etc) won't work. To use a shell, you need to explicitly call out to that shell. Exit status of 0 is treated as live/healthy and non-zero is unhealthy.
          //
          // **Note:** This function appends passed data to existing values
          withCommandMixin(command): { livenessProbe+: { exec+: { command+: if std.isArray(v=command) then command else [command] } } },
        },
        // GRPCAction specifies an action involving a GRPC service.
        grpc: {
          // Port number of the gRPC service. Number must be in the range 1 to 65535.
          withPort(port): { livenessProbe+: { grpc+: { port: port } } },
          // Service is the name of the service to place in the gRPC HealthCheckRequest (see https://github.com/grpc/grpc/blob/master/doc/health-checking.md).
          //
          // If this is not specified, the default behavior is defined by gRPC.
          withService(service): { livenessProbe+: { grpc+: { service: service } } },
        },
        // HTTPGetAction describes an action based on HTTP Get requests.
        httpGet: {
          // Helpers to construct a single item of `httpHeaders`.
          //
          // Custom headers to set in the request. HTTP allows repeated headers.
          httpHeaders: {
            // The header field name. This will be canonicalized upon output, so case-variant names will be understood as the same header.
            withName(name): { name: name },
            // The header field value
            withValue(value): { value: value },
          },
          // Transforms each element using the function f.
          mapHttpHeaders(f): { livenessProbe+: { httpGet+: { httpHeaders: std.map(f, super.httpHeaders) } } },
          // Transforms the element whose `name` matches using transformFunc.
          mapHttpHeadersByName(name, transformFunc): { livenessProbe+: { httpGet+: { httpHeaders: [if c.name == name then transformFunc(c) else c for c in super.httpHeaders] } } },
          // Host name to connect to, defaults to the pod IP. You probably want to set "Host" in httpHeaders instead.
          withHost(host): { livenessProbe+: { httpGet+: { host: host } } },
          // Custom headers to set in the request. HTTP allows repeated headers.
          withHttpHeaders(httpHeaders): { livenessProbe+: { httpGet+: { httpHeaders: if std.isArray(v=httpHeaders) then httpHeaders else [httpHeaders] } } },
          // Custom headers to set in the request. HTTP allows repeated headers.
          //
          // **Note:** This function appends passed data to existing values
          withHttpHeadersMixin(httpHeaders): { livenessProbe+: { httpGet+: { httpHeaders+: if std.isArray(v=httpHeaders) then httpHeaders else [httpHeaders] } } },
          // Path to access on the HTTP server.
          withPath(path): { livenessProbe+: { httpGet+: { path: path } } },
          withPort(port): { livenessProbe+: { httpGet+: { port: port } } },
          // Scheme to use for connecting to the host. Defaults to HTTP.
          withScheme(scheme): { livenessProbe+: { httpGet+: { scheme: scheme } } },
        },
        // TCPSocketAction describes an action based on opening a socket
        tcpSocket: {
          // Optional: Host name to connect to, defaults to the pod IP.
          withHost(host): { livenessProbe+: { tcpSocket+: { host: host } } },
          withPort(port): { livenessProbe+: { tcpSocket+: { port: port } } },
        },
        // ExecAction describes a "run in container" action.
        withExec(exec): { livenessProbe+: { exec: exec } },
        // ExecAction describes a "run in container" action.
        //
        // **Note:** This function merges passed data with existing values
        withExecMixin(exec): { livenessProbe+: { exec+: exec } },
        // Minimum consecutive failures for the probe to be considered failed after having succeeded. Defaults to 3. Minimum value is 1.
        withFailureThreshold(failureThreshold): { livenessProbe+: { failureThreshold: failureThreshold } },
        // GRPCAction specifies an action involving a GRPC service.
        withGrpc(grpc): { livenessProbe+: { grpc: grpc } },
        // GRPCAction specifies an action involving a GRPC service.
        //
        // **Note:** This function merges passed data with existing values
        withGrpcMixin(grpc): { livenessProbe+: { grpc+: grpc } },
        // HTTPGetAction describes an action based on HTTP Get requests.
        withHttpGet(httpGet): { livenessProbe+: { httpGet: httpGet } },
        // HTTPGetAction describes an action based on HTTP Get requests.
        //
        // **Note:** This function merges passed data with existing values
        withHttpGetMixin(httpGet): { livenessProbe+: { httpGet+: httpGet } },
        // Number of seconds after the container has started before liveness probes are initiated. More info: https://kubernetes.io/docs/concepts/workloads/pods/pod-lifecycle#container-probes
        withInitialDelaySeconds(initialDelaySeconds): { livenessProbe+: { initialDelaySeconds: initialDelaySeconds } },
        // How often (in seconds) to perform the probe. Default to 10 seconds. Minimum value is 1.
        withPeriodSeconds(periodSeconds): { livenessProbe+: { periodSeconds: periodSeconds } },
        // Minimum consecutive successes for the probe to be considered successful after having failed. Defaults to 1. Must be 1 for liveness and startup. Minimum value is 1.
        withSuccessThreshold(successThreshold): { livenessProbe+: { successThreshold: successThreshold } },
        // TCPSocketAction describes an action based on opening a socket
        withTcpSocket(tcpSocket): { livenessProbe+: { tcpSocket: tcpSocket } },
        // TCPSocketAction describes an action based on opening a socket
        //
        // **Note:** This function merges passed data with existing values
        withTcpSocketMixin(tcpSocket): { livenessProbe+: { tcpSocket+: tcpSocket } },
        // Optional duration in seconds the pod needs to terminate gracefully upon probe failure. The grace period is the duration in seconds after the processes running in the pod are sent a termination signal and the time when the processes are forcibly halted with a kill signal. Set this value longer than the expected cleanup time for your process. If this value is nil, the pod's terminationGracePeriodSeconds will be used. Otherwise, this value overrides the value provided by the pod spec. Value must be non-negative integer. The value zero indicates stop immediately via the kill signal (no opportunity to shut down). This is a beta field and requires enabling ProbeTerminationGracePeriod feature gate. Minimum value is 1. spec.terminationGracePeriodSeconds is used if unset.
        withTerminationGracePeriodSeconds(terminationGracePeriodSeconds): { livenessProbe+: { terminationGracePeriodSeconds: terminationGracePeriodSeconds } },
        // Number of seconds after which the probe times out. Defaults to 1 second. Minimum value is 1. More info: https://kubernetes.io/docs/concepts/workloads/pods/pod-lifecycle#container-probes
        withTimeoutSeconds(timeoutSeconds): { livenessProbe+: { timeoutSeconds: timeoutSeconds } },
      },
      // Transforms each element using the function f.
      mapArgs(f): { args: std.map(f, super.args) },
      // Transforms each element using the function f.
      mapCommand(f): { command: std.map(f, super.command) },
      // Transforms each element using the function f.
      mapEnv(f): { env: std.map(f, super.env) },
      // Transforms the element whose `name` matches using transformFunc.
      mapEnvByName(name, transformFunc): { env: [if c.name == name then transformFunc(c) else c for c in super.env] },
      // Transforms each element using the function f.
      mapEnvFrom(f): { envFrom: std.map(f, super.envFrom) },
      // Transforms each element using the function f.
      mapPorts(f): { ports: std.map(f, super.ports) },
      // Transforms the element whose `name` matches using transformFunc.
      mapPortsByName(name, transformFunc): { ports: [if c.name == name then transformFunc(c) else c for c in super.ports] },
      // Transforms each element using the function f.
      mapResizePolicy(f): { resizePolicy: std.map(f, super.resizePolicy) },
      // Transforms each element using the function f.
      mapVolumeDevices(f): { volumeDevices: std.map(f, super.volumeDevices) },
      // Transforms the element whose `name` matches using transformFunc.
      mapVolumeDevicesByName(name, transformFunc): { volumeDevices: [if c.name == name then transformFunc(c) else c for c in super.volumeDevices] },
      // Transforms each element using the function f.
      mapVolumeMounts(f): { volumeMounts: std.map(f, super.volumeMounts) },
      // Transforms the element whose `name` matches using transformFunc.
      mapVolumeMountsByName(name, transformFunc): { volumeMounts: [if c.name == name then transformFunc(c) else c for c in super.volumeMounts] },
      // Helpers to construct a single item of `ports`.
      //
      // List of ports to expose from the container. Not specifying a port here DOES NOT prevent that port from being exposed. Any port which is listening on the default "0.0.0.0" address inside a container will be accessible from the network. Modifying this array with strategic merge patch may corrupt the data. For more information See https://github.com/kubernetes/kubernetes/issues/108255. Cannot be updated.
      ports: {
        // Number of port to expose on the pod's IP address. This must be a valid port number, 0 < x < 65536.
        withContainerPort(containerPort): { containerPort: containerPort },
        // What host IP to bind the external port to.
        withHostIP(hostIP): { hostIP: hostIP },
        // Number of port to expose on the host. If specified, this must be a valid port number, 0 < x < 65536. If HostNetwork is specified, this must match ContainerPort. Most containers do not need this.
        withHostPort(hostPort): { hostPort: hostPort },
        // If specified, this must be an IANA_SVC_NAME and unique within the pod. Each named port in a pod must have a unique name. Name for the port that can be referred to by services.
        withName(name): { name: name },
        // Protocol for port. Must be UDP, TCP, or SCTP. Defaults to "TCP".
        withProtocol(protocol): { protocol: protocol },
      },
      // Probe describes a health check to be performed against a container to determine whether it is alive or ready to receive traffic.
      readinessProbe: {
        // ExecAction describes a "run in container" action.
        exec: {
          // Transforms each element using the function f.
          mapCommand(f): { readinessProbe+: { exec+: { command: std.map(f, super.command) } } },
          // Command is the command line to execute inside the container, the working directory for the command  is root ('/') in the container's filesystem. The command is simply exec'd, it is not run inside a shell, so traditional shell instructions ('|', etc) won't work. To use a shell, you need to explicitly call out to that shell. Exit status of 0 is treated as live/healthy and non-zero is unhealthy.
          withCommand(command): { readinessProbe+: { exec+: { command: if std.isArray(v=command) then command else [command] } } },
          // Command is the command line to execute inside the container, the working directory for the command  is root ('/') in the container's filesystem. The command is simply exec'd, it is not run inside a shell, so traditional shell instructions ('|', etc) won't work. To use a shell, you need to explicitly call out to that shell. Exit status of 0 is treated as live/healthy and non-zero is unhealthy.
          //
          // **Note:** This function appends passed data to existing values
          withCommandMixin(command): { readinessProbe+: { exec+: { command+: if std.isArray(v=command) then command else [command] } } },
        },
        // GRPCAction specifies an action involving a GRPC service.
        grpc: {
          // Port number of the gRPC service. Number must be in the range 1 to 65535.
          withPort(port): { readinessProbe+: { grpc+: { port: port } } },
          // Service is the name of the service to place in the gRPC HealthCheckRequest (see https://github.com/grpc/grpc/blob/master/doc/health-checking.md).
          //
          // If this is not specified, the default behavior is defined by gRPC.
          withService(service): { readinessProbe+: { grpc+: { service: service } } },
        },
        // HTTPGetAction describes an action based on HTTP Get requests.
        httpGet: {
          // Helpers to construct a single item of `httpHeaders`.
          //
          // Custom headers to set in the request. HTTP allows repeated headers.
          httpHeaders: {
            // The header field name. This will be canonicalized upon output, so case-variant names will be understood as the same header.
            withName(name): { name: name },
            // The header field value
            withValue(value): { value: value },
          },
          // Transforms each element using the function f.
          mapHttpHeaders(f): { readinessProbe+: { httpGet+: { httpHeaders: std.map(f, super.httpHeaders) } } },
          // Transforms the element whose `name` matches using transformFunc.
          mapHttpHeadersByName(name, transformFunc): { readinessProbe+: { httpGet+: { httpHeaders: [if c.name == name then transformFunc(c) else c for c in super.httpHeaders] } } },
          // Host name to connect to, defaults to the pod IP. You probably want to set "Host" in httpHeaders instead.
          withHost(host): { readinessProbe+: { httpGet+: { host: host } } },
          // Custom headers to set in the request. HTTP allows repeated headers.
          withHttpHeaders(httpHeaders): { readinessProbe+: { httpGet+: { httpHeaders: if std.isArray(v=httpHeaders) then httpHeaders else [httpHeaders] } } },
          // Custom headers to set in the request. HTTP allows repeated headers.
          //
          // **Note:** This function appends passed data to existing values
          withHttpHeadersMixin(httpHeaders): { readinessProbe+: { httpGet+: { httpHeaders+: if std.isArray(v=httpHeaders) then httpHeaders else [httpHeaders] } } },
          // Path to access on the HTTP server.
          withPath(path): { readinessProbe+: { httpGet+: { path: path } } },
          withPort(port): { readinessProbe+: { httpGet+: { port: port } } },
          // Scheme to use for connecting to the host. Defaults to HTTP.
          withScheme(scheme): { readinessProbe+: { httpGet+: { scheme: scheme } } },
        },
        // TCPSocketAction describes an action based on opening a socket
        tcpSocket: {
          // Optional: Host name to connect to, defaults to the pod IP.
          withHost(host): { readinessProbe+: { tcpSocket+: { host: host } } },
          withPort(port): { readinessProbe+: { tcpSocket+: { port: port } } },
        },
        // ExecAction describes a "run in container" action.
        withExec(exec): { readinessProbe+: { exec: exec } },
        // ExecAction describes a "run in container" action.
        //
        // **Note:** This function merges passed data with existing values
        withExecMixin(exec): { readinessProbe+: { exec+: exec } },
        // Minimum consecutive failures for the probe to be considered failed after having succeeded. Defaults to 3. Minimum value is 1.
        withFailureThreshold(failureThreshold): { readinessProbe+: { failureThreshold: failureThreshold } },
        // GRPCAction specifies an action involving a GRPC service.
        withGrpc(grpc): { readinessProbe+: { grpc: grpc } },
        // GRPCAction specifies an action involving a GRPC service.
        //
        // **Note:** This function merges passed data with existing values
        withGrpcMixin(grpc): { readinessProbe+: { grpc+: grpc } },
        // HTTPGetAction describes an action based on HTTP Get requests.
        withHttpGet(httpGet): { readinessProbe+: { httpGet: httpGet } },
        // HTTPGetAction describes an action based on HTTP Get requests.
        //
        // **Note:** This function merges passed data with existing values
        withHttpGetMixin(httpGet): { readinessProbe+: { httpGet+: httpGet } },
        // Number of seconds after the container has started before liveness probes are initiated. More info: https://kubernetes.io/docs/concepts/workloads/pods/pod-lifecycle#container-probes
        withInitialDelaySeconds(initialDelaySeconds): { readinessProbe+: { initialDelaySeconds: initialDelaySeconds } },
        // How often (in seconds) to perform the probe. Default to 10 seconds. Minimum value is 1.
        withPeriodSeconds(periodSeconds): { readinessProbe+: { periodSeconds: periodSeconds } },
        // Minimum consecutive successes for the probe to be considered successful after having failed. Defaults to 1. Must be 1 for liveness and startup. Minimum value is 1.
        withSuccessThreshold(successThreshold): { readinessProbe+: { successThreshold: successThreshold } },
        // TCPSocketAction describes an action based on opening a socket
        withTcpSocket(tcpSocket): { readinessProbe+: { tcpSocket: tcpSocket } },
        // TCPSocketAction describes an action based on opening a socket
        //
        // **Note:** This function merges passed data with existing values
        withTcpSocketMixin(tcpSocket): { readinessProbe+: { tcpSocket+: tcpSocket } },
        // Optional duration in seconds the pod needs to terminate gracefully upon probe failure. The grace period is the duration in seconds after the processes running in the pod are sent a termination signal and the time when the processes are forcibly halted with a kill signal. Set this value longer than the expected cleanup time for your process. If this value is nil, the pod's terminationGracePeriodSeconds will be used. Otherwise, this value overrides the value provided by the pod spec. Value must be non-negative integer. The value zero indicates stop immediately via the kill signal (no opportunity to shut down). This is a beta field and requires enabling ProbeTerminationGracePeriod feature gate. Minimum value is 1. spec.terminationGracePeriodSeconds is used if unset.
        withTerminationGracePeriodSeconds(terminationGracePeriodSeconds): { readinessProbe+: { terminationGracePeriodSeconds: terminationGracePeriodSeconds } },
        // Number of seconds after which the probe times out. Defaults to 1 second. Minimum value is 1. More info: https://kubernetes.io/docs/concepts/workloads/pods/pod-lifecycle#container-probes
        withTimeoutSeconds(timeoutSeconds): { readinessProbe+: { timeoutSeconds: timeoutSeconds } },
      },
      // Helpers to construct a single item of `resizePolicy`.
      //
      // Resources resize policy for the container.
      resizePolicy: {
        // Name of the resource to which this resource resize policy applies. Supported values: cpu, memory.
        withResourceName(resourceName): { resourceName: resourceName },
        // Restart policy to apply when specified resource is resized. If not specified, it defaults to NotRequired.
        withRestartPolicy(restartPolicy): { restartPolicy: restartPolicy },
      },
      // ResourceRequirements describes the compute resource requirements.
      resources: {
        // Helpers to construct a single item of `claims`.
        //
        // Claims lists the names of resources, defined in spec.resourceClaims, that are used by this container.
        //
        // This is an alpha field and requires enabling the DynamicResourceAllocation feature gate.
        //
        // This field is immutable. It can only be set for containers.
        claims: {
          // Name must match the name of one entry in pod.spec.resourceClaims of the Pod where this field is used. It makes that resource available inside a container.
          withName(name): { name: name },
          // Request is the name chosen for a request in the referenced claim. If empty, everything from the claim is made available, otherwise only the result of this request.
          withRequest(request): { request: request },
        },
        // Transforms each element using the function f.
        mapClaims(f): { resources+: { claims: std.map(f, super.claims) } },
        // Transforms the element whose `name` matches using transformFunc.
        mapClaimsByName(name, transformFunc): { resources+: { claims: [if c.name == name then transformFunc(c) else c for c in super.claims] } },
        // Claims lists the names of resources, defined in spec.resourceClaims, that are used by this container.
        //
        // This is an alpha field and requires enabling the DynamicResourceAllocation feature gate.
        //
        // This field is immutable. It can only be set for containers.
        withClaims(claims): { resources+: { claims: if std.isArray(v=claims) then claims else [claims] } },
        // Claims lists the names of resources, defined in spec.resourceClaims, that are used by this container.
        //
        // This is an alpha field and requires enabling the DynamicResourceAllocation feature gate.
        //
        // This field is immutable. It can only be set for containers.
        //
        // **Note:** This function appends passed data to existing values
        withClaimsMixin(claims): { resources+: { claims+: if std.isArray(v=claims) then claims else [claims] } },
        // Limits describes the maximum amount of compute resources allowed. More info: https://kubernetes.io/docs/concepts/configuration/manage-resources-containers/
        withLimits(limits): { resources+: { limits: limits } },
        // Limits describes the maximum amount of compute resources allowed. More info: https://kubernetes.io/docs/concepts/configuration/manage-resources-containers/
        //
        // **Note:** This function merges passed data with existing values
        withLimitsMixin(limits): { resources+: { limits+: limits } },
        // Requests describes the minimum amount of compute resources required. If Requests is omitted for a container, it defaults to Limits if that is explicitly specified, otherwise to an implementation-defined value. Requests cannot exceed Limits. More info: https://kubernetes.io/docs/concepts/configuration/manage-resources-containers/
        withRequests(requests): { resources+: { requests: requests } },
        // Requests describes the minimum amount of compute resources required. If Requests is omitted for a container, it defaults to Limits if that is explicitly specified, otherwise to an implementation-defined value. Requests cannot exceed Limits. More info: https://kubernetes.io/docs/concepts/configuration/manage-resources-containers/
        //
        // **Note:** This function merges passed data with existing values
        withRequestsMixin(requests): { resources+: { requests+: requests } },
      },
      // SecurityContext holds security configuration that will be applied to a container. Some fields are present in both SecurityContext and PodSecurityContext.  When both are set, the values in SecurityContext take precedence.
      securityContext: {
        // AppArmorProfile defines a pod or container's AppArmor settings.
        appArmorProfile: {
          // localhostProfile indicates a profile loaded on the node that should be used. The profile must be preconfigured on the node to work. Must match the loaded name of the profile. Must be set if and only if type is "Localhost".
          withLocalhostProfile(localhostProfile): { securityContext+: { appArmorProfile+: { localhostProfile: localhostProfile } } },
          // type indicates which kind of AppArmor profile will be applied. Valid options are:
          //   Localhost - a profile pre-loaded on the node.
          //   RuntimeDefault - the container runtime's default profile.
          //   Unconfined - no AppArmor enforcement.
          withType(type): { securityContext+: { appArmorProfile+: { type: type } } },
        },
        // Adds and removes POSIX capabilities from running containers.
        capabilities: {
          // Transforms each element using the function f.
          mapAdd(f): { securityContext+: { capabilities+: { add: std.map(f, super.add) } } },
          // Transforms each element using the function f.
          mapDrop(f): { securityContext+: { capabilities+: { drop: std.map(f, super.drop) } } },
          // Added capabilities
          withAdd(add): { securityContext+: { capabilities+: { add: if std.isArray(v=add) then add else [add] } } },
          // Added capabilities
          //
          // **Note:** This function appends passed data to existing values
          withAddMixin(add): { securityContext+: { capabilities+: { add+: if std.isArray(v=add) then add else [add] } } },
          // Removed capabilities
          withDrop(drop): { securityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } },
          // Removed capabilities
          //
          // **Note:** This function appends passed data to existing values
          withDropMixin(drop): { securityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } },
        },
        // SELinuxOptions are the labels to be applied to the container
        seLinuxOptions: {
          // Level is SELinux level label that applies to the container.
          withLevel(level): { securityContext+: { seLinuxOptions+: { level: level } } },
          // Role is a SELinux role label that applies to the container.
          withRole(role): { securityContext+: { seLinuxOptions+: { role: role } } },
          // Type is a SELinux type label that applies to the container.
          withType(type): { securityContext+: { seLinuxOptions+: { type: type } } },
          // User is a SELinux user label that applies to the container.
          withUser(user): { securityContext+: { seLinuxOptions+: { user: user } } },
        },
        // SeccompProfile defines a pod/container's seccomp profile settings. Only one profile source may be set.
        seccompProfile: {
          // localhostProfile indicates a profile defined in a file on the node should be used. The profile must be preconfigured on the node to work. Must be a descending path, relative to the kubelet's configured seccomp profile location. Must be set if type is "Localhost". Must NOT be set for any other type.
          withLocalhostProfile(localhostProfile): { securityContext+: { seccompProfile+: { localhostProfile: localhostProfile } } },
          // type indicates which kind of seccomp profile will be applied. Valid options are:
          //
          // Localhost - a profile defined in a file on the node should be used. RuntimeDefault - the container runtime default profile should be used. Unconfined - no profile should be applied.
          withType(type): { securityContext+: { seccompProfile+: { type: type } } },
        },
        // WindowsSecurityContextOptions contain Windows-specific options and credentials.
        windowsOptions: {
          // GMSACredentialSpec is where the GMSA admission webhook (https://github.com/kubernetes-sigs/windows-gmsa) inlines the contents of the GMSA credential spec named by the GMSACredentialSpecName field.
          withGmsaCredentialSpec(gmsaCredentialSpec): { securityContext+: { windowsOptions+: { gmsaCredentialSpec: gmsaCredentialSpec } } },
          // GMSACredentialSpecName is the name of the GMSA credential spec to use.
          withGmsaCredentialSpecName(gmsaCredentialSpecName): { securityContext+: { windowsOptions+: { gmsaCredentialSpecName: gmsaCredentialSpecName } } },
          // HostProcess determines if a container should be run as a 'Host Process' container. All of a Pod's containers must have the same effective HostProcess value (it is not allowed to have a mix of HostProcess containers and non-HostProcess containers). In addition, if HostProcess is true then HostNetwork must also be set to true.
          withHostProcess(hostProcess): { securityContext+: { windowsOptions+: { hostProcess: hostProcess } } },
          // The UserName in Windows to run the entrypoint of the container process. Defaults to the user specified in image metadata if unspecified. May also be set in PodSecurityContext. If set in both SecurityContext and PodSecurityContext, the value specified in SecurityContext takes precedence.
          withRunAsUserName(runAsUserName): { securityContext+: { windowsOptions+: { runAsUserName: runAsUserName } } },
        },
        // AllowPrivilegeEscalation controls whether a process can gain more privileges than its parent process. This bool directly controls if the no_new_privs flag will be set on the container process. AllowPrivilegeEscalation is true always when the container is: 1) run as Privileged 2) has CAP_SYS_ADMIN Note that this field cannot be set when spec.os.name is windows.
        withAllowPrivilegeEscalation(allowPrivilegeEscalation): { securityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } },
        // AppArmorProfile defines a pod or container's AppArmor settings.
        withAppArmorProfile(appArmorProfile): { securityContext+: { appArmorProfile: appArmorProfile } },
        // AppArmorProfile defines a pod or container's AppArmor settings.
        //
        // **Note:** This function merges passed data with existing values
        withAppArmorProfileMixin(appArmorProfile): { securityContext+: { appArmorProfile+: appArmorProfile } },
        // Adds and removes POSIX capabilities from running containers.
        withCapabilities(capabilities): { securityContext+: { capabilities: capabilities } },
        // Adds and removes POSIX capabilities from running containers.
        //
        // **Note:** This function merges passed data with existing values
        withCapabilitiesMixin(capabilities): { securityContext+: { capabilities+: capabilities } },
        // Run container in privileged mode. Processes in privileged containers are essentially equivalent to root on the host. Defaults to false. Note that this field cannot be set when spec.os.name is windows.
        withPrivileged(privileged): { securityContext+: { privileged: privileged } },
        // procMount denotes the type of proc mount to use for the containers. The default value is Default which uses the container runtime defaults for readonly paths and masked paths. This requires the ProcMountType feature flag to be enabled. Note that this field cannot be set when spec.os.name is windows.
        withProcMount(procMount): { securityContext+: { procMount: procMount } },
        // Whether this container has a read-only root filesystem. Default is false. Note that this field cannot be set when spec.os.name is windows.
        withReadOnlyRootFilesystem(readOnlyRootFilesystem): { securityContext+: { readOnlyRootFilesystem: readOnlyRootFilesystem } },
        // The GID to run the entrypoint of the container process. Uses runtime default if unset. May also be set in PodSecurityContext.  If set in both SecurityContext and PodSecurityContext, the value specified in SecurityContext takes precedence. Note that this field cannot be set when spec.os.name is windows.
        withRunAsGroup(runAsGroup): { securityContext+: { runAsGroup: runAsGroup } },
        // Indicates that the container must run as a non-root user. If true, the Kubelet will validate the image at runtime to ensure that it does not run as UID 0 (root) and fail to start the container if it does. If unset or false, no such validation will be performed. May also be set in PodSecurityContext.  If set in both SecurityContext and PodSecurityContext, the value specified in SecurityContext takes precedence.
        withRunAsNonRoot(runAsNonRoot): { securityContext+: { runAsNonRoot: runAsNonRoot } },
        // The UID to run the entrypoint of the container process. Defaults to user specified in image metadata if unspecified. May also be set in PodSecurityContext.  If set in both SecurityContext and PodSecurityContext, the value specified in SecurityContext takes precedence. Note that this field cannot be set when spec.os.name is windows.
        withRunAsUser(runAsUser): { securityContext+: { runAsUser: runAsUser } },
        // SELinuxOptions are the labels to be applied to the container
        withSeLinuxOptions(seLinuxOptions): { securityContext+: { seLinuxOptions: seLinuxOptions } },
        // SELinuxOptions are the labels to be applied to the container
        //
        // **Note:** This function merges passed data with existing values
        withSeLinuxOptionsMixin(seLinuxOptions): { securityContext+: { seLinuxOptions+: seLinuxOptions } },
        // SeccompProfile defines a pod/container's seccomp profile settings. Only one profile source may be set.
        withSeccompProfile(seccompProfile): { securityContext+: { seccompProfile: seccompProfile } },
        // SeccompProfile defines a pod/container's seccomp profile settings. Only one profile source may be set.
        //
        // **Note:** This function merges passed data with existing values
        withSeccompProfileMixin(seccompProfile): { securityContext+: { seccompProfile+: seccompProfile } },
        // WindowsSecurityContextOptions contain Windows-specific options and credentials.
        withWindowsOptions(windowsOptions): { securityContext+: { windowsOptions: windowsOptions } },
        // WindowsSecurityContextOptions contain Windows-specific options and credentials.
        //
        // **Note:** This function merges passed data with existing values
        withWindowsOptionsMixin(windowsOptions): { securityContext+: { windowsOptions+: windowsOptions } },
      },
      // Probe describes a health check to be performed against a container to determine whether it is alive or ready to receive traffic.
      startupProbe: {
        // ExecAction describes a "run in container" action.
        exec: {
          // Transforms each element using the function f.
          mapCommand(f): { startupProbe+: { exec+: { command: std.map(f, super.command) } } },
          // Command is the command line to execute inside the container, the working directory for the command  is root ('/') in the container's filesystem. The command is simply exec'd, it is not run inside a shell, so traditional shell instructions ('|', etc) won't work. To use a shell, you need to explicitly call out to that shell. Exit status of 0 is treated as live/healthy and non-zero is unhealthy.
          withCommand(command): { startupProbe+: { exec+: { command: if std.isArray(v=command) then command else [command] } } },
          // Command is the command line to execute inside the container, the working directory for the command  is root ('/') in the container's filesystem. The command is simply exec'd, it is not run inside a shell, so traditional shell instructions ('|', etc) won't work. To use a shell, you need to explicitly call out to that shell. Exit status of 0 is treated as live/healthy and non-zero is unhealthy.
          //
          // **Note:** This function appends passed data to existing values
          withCommandMixin(command): { startupProbe+: { exec+: { command+: if std.isArray(v=command) then command else [command] } } },
        },
        // GRPCAction specifies an action involving a GRPC service.
        grpc: {
          // Port number of the gRPC service. Number must be in the range 1 to 65535.
          withPort(port): { startupProbe+: { grpc+: { port: port } } },
          // Service is the name of the service to place in the gRPC HealthCheckRequest (see https://github.com/grpc/grpc/blob/master/doc/health-checking.md).
          //
          // If this is not specified, the default behavior is defined by gRPC.
          withService(service): { startupProbe+: { grpc+: { service: service } } },
        },
        // HTTPGetAction describes an action based on HTTP Get requests.
        httpGet: {
          // Helpers to construct a single item of `httpHeaders`.
          //
          // Custom headers to set in the request. HTTP allows repeated headers.
          httpHeaders: {
            // The header field name. This will be canonicalized upon output, so case-variant names will be understood as the same header.
            withName(name): { name: name },
            // The header field value
            withValue(value): { value: value },
          },
          // Transforms each element using the function f.
          mapHttpHeaders(f): { startupProbe+: { httpGet+: { httpHeaders: std.map(f, super.httpHeaders) } } },
          // Transforms the element whose `name` matches using transformFunc.
          mapHttpHeadersByName(name, transformFunc): { startupProbe+: { httpGet+: { httpHeaders: [if c.name == name then transformFunc(c) else c for c in super.httpHeaders] } } },
          // Host name to connect to, defaults to the pod IP. You probably want to set "Host" in httpHeaders instead.
          withHost(host): { startupProbe+: { httpGet+: { host: host } } },
          // Custom headers to set in the request. HTTP allows repeated headers.
          withHttpHeaders(httpHeaders): { startupProbe+: { httpGet+: { httpHeaders: if std.isArray(v=httpHeaders) then httpHeaders else [httpHeaders] } } },
          // Custom headers to set in the request. HTTP allows repeated headers.
          //
          // **Note:** This function appends passed data to existing values
          withHttpHeadersMixin(httpHeaders): { startupProbe+: { httpGet+: { httpHeaders+: if std.isArray(v=httpHeaders) then httpHeaders else [httpHeaders] } } },
          // Path to access on the HTTP server.
          withPath(path): { startupProbe+: { httpGet+: { path: path } } },
          withPort(port): { startupProbe+: { httpGet+: { port: port } } },
          // Scheme to use for connecting to the host. Defaults to HTTP.
          withScheme(scheme): { startupProbe+: { httpGet+: { scheme: scheme } } },
        },
        // TCPSocketAction describes an action based on opening a socket
        tcpSocket: {
          // Optional: Host name to connect to, defaults to the pod IP.
          withHost(host): { startupProbe+: { tcpSocket+: { host: host } } },
          withPort(port): { startupProbe+: { tcpSocket+: { port: port } } },
        },
        // ExecAction describes a "run in container" action.
        withExec(exec): { startupProbe+: { exec: exec } },
        // ExecAction describes a "run in container" action.
        //
        // **Note:** This function merges passed data with existing values
        withExecMixin(exec): { startupProbe+: { exec+: exec } },
        // Minimum consecutive failures for the probe to be considered failed after having succeeded. Defaults to 3. Minimum value is 1.
        withFailureThreshold(failureThreshold): { startupProbe+: { failureThreshold: failureThreshold } },
        // GRPCAction specifies an action involving a GRPC service.
        withGrpc(grpc): { startupProbe+: { grpc: grpc } },
        // GRPCAction specifies an action involving a GRPC service.
        //
        // **Note:** This function merges passed data with existing values
        withGrpcMixin(grpc): { startupProbe+: { grpc+: grpc } },
        // HTTPGetAction describes an action based on HTTP Get requests.
        withHttpGet(httpGet): { startupProbe+: { httpGet: httpGet } },
        // HTTPGetAction describes an action based on HTTP Get requests.
        //
        // **Note:** This function merges passed data with existing values
        withHttpGetMixin(httpGet): { startupProbe+: { httpGet+: httpGet } },
        // Number of seconds after the container has started before liveness probes are initiated. More info: https://kubernetes.io/docs/concepts/workloads/pods/pod-lifecycle#container-probes
        withInitialDelaySeconds(initialDelaySeconds): { startupProbe+: { initialDelaySeconds: initialDelaySeconds } },
        // How often (in seconds) to perform the probe. Default to 10 seconds. Minimum value is 1.
        withPeriodSeconds(periodSeconds): { startupProbe+: { periodSeconds: periodSeconds } },
        // Minimum consecutive successes for the probe to be considered successful after having failed. Defaults to 1. Must be 1 for liveness and startup. Minimum value is 1.
        withSuccessThreshold(successThreshold): { startupProbe+: { successThreshold: successThreshold } },
        // TCPSocketAction describes an action based on opening a socket
        withTcpSocket(tcpSocket): { startupProbe+: { tcpSocket: tcpSocket } },
        // TCPSocketAction describes an action based on opening a socket
        //
        // **Note:** This function merges passed data with existing values
        withTcpSocketMixin(tcpSocket): { startupProbe+: { tcpSocket+: tcpSocket } },
        // Optional duration in seconds the pod needs to terminate gracefully upon probe failure. The grace period is the duration in seconds after the processes running in the pod are sent a termination signal and the time when the processes are forcibly halted with a kill signal. Set this value longer than the expected cleanup time for your process. If this value is nil, the pod's terminationGracePeriodSeconds will be used. Otherwise, this value overrides the value provided by the pod spec. Value must be non-negative integer. The value zero indicates stop immediately via the kill signal (no opportunity to shut down). This is a beta field and requires enabling ProbeTerminationGracePeriod feature gate. Minimum value is 1. spec.terminationGracePeriodSeconds is used if unset.
        withTerminationGracePeriodSeconds(terminationGracePeriodSeconds): { startupProbe+: { terminationGracePeriodSeconds: terminationGracePeriodSeconds } },
        // Number of seconds after which the probe times out. Defaults to 1 second. Minimum value is 1. More info: https://kubernetes.io/docs/concepts/workloads/pods/pod-lifecycle#container-probes
        withTimeoutSeconds(timeoutSeconds): { startupProbe+: { timeoutSeconds: timeoutSeconds } },
      },
      // Helpers to construct a single item of `volumeDevices`.
      //
      // volumeDevices is the list of block devices to be used by the container.
      volumeDevices: {
        // devicePath is the path inside of the container that the device will be mapped to.
        withDevicePath(devicePath): { devicePath: devicePath },
        // name must match the name of a persistentVolumeClaim in the pod
        withName(name): { name: name },
      },
      // Helpers to construct a single item of `volumeMounts`.
      //
      // Pod volumes to mount into the container's filesystem. Cannot be updated.
      volumeMounts: {
        // Path within the container at which the volume should be mounted.  Must not contain ':'.
        withMountPath(mountPath): { mountPath: mountPath },
        // mountPropagation determines how mounts are propagated from the host to container and the other way around. When not set, MountPropagationNone is used. This field is beta in 1.10. When RecursiveReadOnly is set to IfPossible or to Enabled, MountPropagation must be None or unspecified (which defaults to None).
        withMountPropagation(mountPropagation): { mountPropagation: mountPropagation },
        // This must match the Name of a Volume.
        withName(name): { name: name },
        // Mounted read-only if true, read-write otherwise (false or unspecified). Defaults to false.
        withReadOnly(readOnly): { readOnly: readOnly },
        // RecursiveReadOnly specifies whether read-only mounts should be handled recursively.
        //
        // If ReadOnly is false, this field has no meaning and must be unspecified.
        //
        // If ReadOnly is true, and this field is set to Disabled, the mount is not made recursively read-only.  If this field is set to IfPossible, the mount is made recursively read-only, if it is supported by the container runtime.  If this field is set to Enabled, the mount is made recursively read-only if it is supported by the container runtime, otherwise the pod will not be started and an error will be generated to indicate the reason.
        //
        // If this field is set to IfPossible or Enabled, MountPropagation must be set to None (or be unspecified, which defaults to None).
        //
        // If this field is not specified, it is treated as an equivalent of Disabled.
        withRecursiveReadOnly(recursiveReadOnly): { recursiveReadOnly: recursiveReadOnly },
        // Path within the volume from which the container's volume should be mounted. Defaults to "" (volume's root).
        withSubPath(subPath): { subPath: subPath },
        // Expanded path within the volume from which the container's volume should be mounted. Behaves similarly to SubPath but environment variable references $(VAR_NAME) are expanded using the container's environment. Defaults to "" (volume's root). SubPathExpr and SubPath are mutually exclusive.
        withSubPathExpr(subPathExpr): { subPathExpr: subPathExpr },
      },
      // Arguments to the entrypoint. The container image's CMD is used if this is not provided. Variable references $(VAR_NAME) are expanded using the container's environment. If a variable cannot be resolved, the reference in the input string will be unchanged. Double $$ are reduced to a single $, which allows for escaping the $(VAR_NAME) syntax: i.e. "$$(VAR_NAME)" will produce the string literal "$(VAR_NAME)". Escaped references will never be expanded, regardless of whether the variable exists or not. Cannot be updated. More info: https://kubernetes.io/docs/tasks/inject-data-application/define-command-argument-container/#running-a-command-in-a-shell
      withArgs(args): { args: if std.isArray(v=args) then args else [args] },
      // Arguments to the entrypoint. The container image's CMD is used if this is not provided. Variable references $(VAR_NAME) are expanded using the container's environment. If a variable cannot be resolved, the reference in the input string will be unchanged. Double $$ are reduced to a single $, which allows for escaping the $(VAR_NAME) syntax: i.e. "$$(VAR_NAME)" will produce the string literal "$(VAR_NAME)". Escaped references will never be expanded, regardless of whether the variable exists or not. Cannot be updated. More info: https://kubernetes.io/docs/tasks/inject-data-application/define-command-argument-container/#running-a-command-in-a-shell
      //
      // **Note:** This function appends passed data to existing values
      withArgsMixin(args): { args+: if std.isArray(v=args) then args else [args] },
      // Entrypoint array. Not executed within a shell. The container image's ENTRYPOINT is used if this is not provided. Variable references $(VAR_NAME) are expanded using the container's environment. If a variable cannot be resolved, the reference in the input string will be unchanged. Double $$ are reduced to a single $, which allows for escaping the $(VAR_NAME) syntax: i.e. "$$(VAR_NAME)" will produce the string literal "$(VAR_NAME)". Escaped references will never be expanded, regardless of whether the variable exists or not. Cannot be updated. More info: https://kubernetes.io/docs/tasks/inject-data-application/define-command-argument-container/#running-a-command-in-a-shell
      withCommand(command): { command: if std.isArray(v=command) then command else [command] },
      // Entrypoint array. Not executed within a shell. The container image's ENTRYPOINT is used if this is not provided. Variable references $(VAR_NAME) are expanded using the container's environment. If a variable cannot be resolved, the reference in the input string will be unchanged. Double $$ are reduced to a single $, which allows for escaping the $(VAR_NAME) syntax: i.e. "$$(VAR_NAME)" will produce the string literal "$(VAR_NAME)". Escaped references will never be expanded, regardless of whether the variable exists or not. Cannot be updated. More info: https://kubernetes.io/docs/tasks/inject-data-application/define-command-argument-container/#running-a-command-in-a-shell
      //
      // **Note:** This function appends passed data to existing values
      withCommandMixin(command): { command+: if std.isArray(v=command) then command else [command] },
      // List of environment variables to set in the container. Cannot be updated.
      withEnv(env): { env: if std.isArray(v=env) then env else [env] },
      // List of sources to populate environment variables in the container. The keys defined within a source must be a C_IDENTIFIER. All invalid keys will be reported as an event when the container is starting. When a key exists in multiple sources, the value associated with the last source will take precedence. Values defined by an Env with a duplicate key will take precedence. Cannot be updated.
      withEnvFrom(envFrom): { envFrom: if std.isArray(v=envFrom) then envFrom else [envFrom] },
      // List of sources to populate environment variables in the container. The keys defined within a source must be a C_IDENTIFIER. All invalid keys will be reported as an event when the container is starting. When a key exists in multiple sources, the value associated with the last source will take precedence. Values defined by an Env with a duplicate key will take precedence. Cannot be updated.
      //
      // **Note:** This function appends passed data to existing values
      withEnvFromMixin(envFrom): { envFrom+: if std.isArray(v=envFrom) then envFrom else [envFrom] },
      // List of environment variables to set in the container. Cannot be updated.
      //
      // **Note:** This function appends passed data to existing values
      withEnvMixin(env): { env+: if std.isArray(v=env) then env else [env] },
      // Container image name. More info: https://kubernetes.io/docs/concepts/containers/images This field is optional to allow higher level config management to default or override container images in workload controllers like Deployments and StatefulSets.
      withImage(image): { image: image },
      // Image pull policy. One of Always, Never, IfNotPresent. Defaults to Always if :latest tag is specified, or IfNotPresent otherwise. Cannot be updated. More info: https://kubernetes.io/docs/concepts/containers/images#updating-images
      withImagePullPolicy(imagePullPolicy): { imagePullPolicy: imagePullPolicy },
      // Lifecycle describes actions that the management system should take in response to container lifecycle events. For the PostStart and PreStop lifecycle handlers, management of the container blocks until the action is complete, unless the container process fails, in which case the handler is aborted.
      withLifecycle(lifecycle): { lifecycle: lifecycle },
      // Lifecycle describes actions that the management system should take in response to container lifecycle events. For the PostStart and PreStop lifecycle handlers, management of the container blocks until the action is complete, unless the container process fails, in which case the handler is aborted.
      //
      // **Note:** This function merges passed data with existing values
      withLifecycleMixin(lifecycle): { lifecycle+: lifecycle },
      // Probe describes a health check to be performed against a container to determine whether it is alive or ready to receive traffic.
      withLivenessProbe(livenessProbe): { livenessProbe: livenessProbe },
      // Probe describes a health check to be performed against a container to determine whether it is alive or ready to receive traffic.
      //
      // **Note:** This function merges passed data with existing values
      withLivenessProbeMixin(livenessProbe): { livenessProbe+: livenessProbe },
      // Name of the container specified as a DNS_LABEL. Each container in a pod must have a unique name (DNS_LABEL). Cannot be updated.
      withName(name): { name: name },
      // List of ports to expose from the container. Not specifying a port here DOES NOT prevent that port from being exposed. Any port which is listening on the default "0.0.0.0" address inside a container will be accessible from the network. Modifying this array with strategic merge patch may corrupt the data. For more information See https://github.com/kubernetes/kubernetes/issues/108255. Cannot be updated.
      withPorts(ports): { ports: if std.isArray(v=ports) then ports else [ports] },
      // List of ports to expose from the container. Not specifying a port here DOES NOT prevent that port from being exposed. Any port which is listening on the default "0.0.0.0" address inside a container will be accessible from the network. Modifying this array with strategic merge patch may corrupt the data. For more information See https://github.com/kubernetes/kubernetes/issues/108255. Cannot be updated.
      //
      // **Note:** This function appends passed data to existing values
      withPortsMixin(ports): { ports+: if std.isArray(v=ports) then ports else [ports] },
      // Probe describes a health check to be performed against a container to determine whether it is alive or ready to receive traffic.
      withReadinessProbe(readinessProbe): { readinessProbe: readinessProbe },
      // Probe describes a health check to be performed against a container to determine whether it is alive or ready to receive traffic.
      //
      // **Note:** This function merges passed data with existing values
      withReadinessProbeMixin(readinessProbe): { readinessProbe+: readinessProbe },
      // Resources resize policy for the container.
      withResizePolicy(resizePolicy): { resizePolicy: if std.isArray(v=resizePolicy) then resizePolicy else [resizePolicy] },
      // Resources resize policy for the container.
      //
      // **Note:** This function appends passed data to existing values
      withResizePolicyMixin(resizePolicy): { resizePolicy+: if std.isArray(v=resizePolicy) then resizePolicy else [resizePolicy] },
      // ResourceRequirements describes the compute resource requirements.
      withResources(resources): { resources: resources },
      // ResourceRequirements describes the compute resource requirements.
      //
      // **Note:** This function merges passed data with existing values
      withResourcesMixin(resources): { resources+: resources },
      // RestartPolicy defines the restart behavior of individual containers in a pod. This field may only be set for init containers, and the only allowed value is "Always". For non-init containers or when this field is not specified, the restart behavior is defined by the Pod's restart policy and the container type. Setting the RestartPolicy as "Always" for the init container will have the following effect: this init container will be continually restarted on exit until all regular containers have terminated. Once all regular containers have completed, all init containers with restartPolicy "Always" will be shut down. This lifecycle differs from normal init containers and is often referred to as a "sidecar" container. Although this init container still starts in the init container sequence, it does not wait for the container to complete before proceeding to the next init container. Instead, the next init container starts immediately after this init container is started, or after any startupProbe has successfully completed.
      withRestartPolicy(restartPolicy): { restartPolicy: restartPolicy },
      // SecurityContext holds security configuration that will be applied to a container. Some fields are present in both SecurityContext and PodSecurityContext.  When both are set, the values in SecurityContext take precedence.
      withSecurityContext(securityContext): { securityContext: securityContext },
      // SecurityContext holds security configuration that will be applied to a container. Some fields are present in both SecurityContext and PodSecurityContext.  When both are set, the values in SecurityContext take precedence.
      //
      // **Note:** This function merges passed data with existing values
      withSecurityContextMixin(securityContext): { securityContext+: securityContext },
      // Probe describes a health check to be performed against a container to determine whether it is alive or ready to receive traffic.
      withStartupProbe(startupProbe): { startupProbe: startupProbe },
      // Probe describes a health check to be performed against a container to determine whether it is alive or ready to receive traffic.
      //
      // **Note:** This function merges passed data with existing values
      withStartupProbeMixin(startupProbe): { startupProbe+: startupProbe },
      // Whether this container should allocate a buffer for stdin in the container runtime. If this is not set, reads from stdin in the container will always result in EOF. Default is false.
      withStdin(stdin): { stdin: stdin },
      // Whether the container runtime should close the stdin channel after it has been opened by a single attach. When stdin is true the stdin stream will remain open across multiple attach sessions. If stdinOnce is set to true, stdin is opened on container start, is empty until the first client attaches to stdin, and then remains open and accepts data until the client disconnects, at which time stdin is closed and remains closed until the container is restarted. If this flag is false, a container processes that reads from stdin will never receive an EOF. Default is false
      withStdinOnce(stdinOnce): { stdinOnce: stdinOnce },
      // Optional: Path at which the file to which the container's termination message will be written is mounted into the container's filesystem. Message written is intended to be brief final status, such as an assertion failure message. Will be truncated by the node if greater than 4096 bytes. The total message length across all containers will be limited to 12kb. Defaults to /dev/termination-log. Cannot be updated.
      withTerminationMessagePath(terminationMessagePath): { terminationMessagePath: terminationMessagePath },
      // Indicate how the termination message should be populated. File will use the contents of terminationMessagePath to populate the container status message on both success and failure. FallbackToLogsOnError will use the last chunk of container log output if the termination message file is empty and the container exited with an error. The log output is limited to 2048 bytes or 80 lines, whichever is smaller. Defaults to File. Cannot be updated.
      withTerminationMessagePolicy(terminationMessagePolicy): { terminationMessagePolicy: terminationMessagePolicy },
      // Whether this container should allocate a TTY for itself, also requires 'stdin' to be true. Default is false.
      withTty(tty): { tty: tty },
      // volumeDevices is the list of block devices to be used by the container.
      withVolumeDevices(volumeDevices): { volumeDevices: if std.isArray(v=volumeDevices) then volumeDevices else [volumeDevices] },
      // volumeDevices is the list of block devices to be used by the container.
      //
      // **Note:** This function appends passed data to existing values
      withVolumeDevicesMixin(volumeDevices): { volumeDevices+: if std.isArray(v=volumeDevices) then volumeDevices else [volumeDevices] },
      // Pod volumes to mount into the container's filesystem. Cannot be updated.
      withVolumeMounts(volumeMounts): { volumeMounts: if std.isArray(v=volumeMounts) then volumeMounts else [volumeMounts] },
      // Pod volumes to mount into the container's filesystem. Cannot be updated.
      //
      // **Note:** This function appends passed data to existing values
      withVolumeMountsMixin(volumeMounts): { volumeMounts+: if std.isArray(v=volumeMounts) then volumeMounts else [volumeMounts] },
      // Container's working directory. If not specified, the container runtime's default will be used, which might be configured in the container image. Cannot be updated.
      withWorkingDir(workingDir): { workingDir: workingDir },
    },
    // Lifecycle describes actions that the management system should take in response to container lifecycle events. For the PostStart and PreStop lifecycle handlers, management of the container blocks until the action is complete, unless the container process fails, in which case the handler is aborted.
    lifecycleHooks: {
      // LifecycleHandler defines a specific action that should be taken in a lifecycle hook. One and only one of the fields, except TCPSocket must be specified.
      postStart: {
        // ExecAction describes a "run in container" action.
        exec: {
          // Transforms each element using the function f.
          mapCommand(f): { backstage+: { lifecycleHooks+: { postStart+: { exec+: { command: std.map(f, super.command) } } } } },
          // Command is the command line to execute inside the container, the working directory for the command  is root ('/') in the container's filesystem. The command is simply exec'd, it is not run inside a shell, so traditional shell instructions ('|', etc) won't work. To use a shell, you need to explicitly call out to that shell. Exit status of 0 is treated as live/healthy and non-zero is unhealthy.
          withCommand(command): { backstage+: { lifecycleHooks+: { postStart+: { exec+: { command: if std.isArray(v=command) then command else [command] } } } } },
          // Command is the command line to execute inside the container, the working directory for the command  is root ('/') in the container's filesystem. The command is simply exec'd, it is not run inside a shell, so traditional shell instructions ('|', etc) won't work. To use a shell, you need to explicitly call out to that shell. Exit status of 0 is treated as live/healthy and non-zero is unhealthy.
          //
          // **Note:** This function appends passed data to existing values
          withCommandMixin(command): { backstage+: { lifecycleHooks+: { postStart+: { exec+: { command+: if std.isArray(v=command) then command else [command] } } } } },
        },
        // HTTPGetAction describes an action based on HTTP Get requests.
        httpGet: {
          // Helpers to construct a single item of `httpHeaders`.
          //
          // Custom headers to set in the request. HTTP allows repeated headers.
          httpHeaders: {
            // The header field name. This will be canonicalized upon output, so case-variant names will be understood as the same header.
            withName(name): { name: name },
            // The header field value
            withValue(value): { value: value },
          },
          // Transforms each element using the function f.
          mapHttpHeaders(f): { backstage+: { lifecycleHooks+: { postStart+: { httpGet+: { httpHeaders: std.map(f, super.httpHeaders) } } } } },
          // Transforms the element whose `name` matches using transformFunc.
          mapHttpHeadersByName(name, transformFunc): { backstage+: { lifecycleHooks+: { postStart+: { httpGet+: { httpHeaders: [if c.name == name then transformFunc(c) else c for c in super.httpHeaders] } } } } },
          // Host name to connect to, defaults to the pod IP. You probably want to set "Host" in httpHeaders instead.
          withHost(host): { backstage+: { lifecycleHooks+: { postStart+: { httpGet+: { host: host } } } } },
          // Custom headers to set in the request. HTTP allows repeated headers.
          withHttpHeaders(httpHeaders): { backstage+: { lifecycleHooks+: { postStart+: { httpGet+: { httpHeaders: if std.isArray(v=httpHeaders) then httpHeaders else [httpHeaders] } } } } },
          // Custom headers to set in the request. HTTP allows repeated headers.
          //
          // **Note:** This function appends passed data to existing values
          withHttpHeadersMixin(httpHeaders): { backstage+: { lifecycleHooks+: { postStart+: { httpGet+: { httpHeaders+: if std.isArray(v=httpHeaders) then httpHeaders else [httpHeaders] } } } } },
          // Path to access on the HTTP server.
          withPath(path): { backstage+: { lifecycleHooks+: { postStart+: { httpGet+: { path: path } } } } },
          withPort(port): { backstage+: { lifecycleHooks+: { postStart+: { httpGet+: { port: port } } } } },
          // Scheme to use for connecting to the host. Defaults to HTTP.
          withScheme(scheme): { backstage+: { lifecycleHooks+: { postStart+: { httpGet+: { scheme: scheme } } } } },
        },
        // SleepAction describes a "sleep" action.
        sleep: {
          // Seconds is the number of seconds to sleep.
          withSeconds(seconds): { backstage+: { lifecycleHooks+: { postStart+: { sleep+: { seconds: seconds } } } } },
        },
        // TCPSocketAction describes an action based on opening a socket
        tcpSocket: {
          // Optional: Host name to connect to, defaults to the pod IP.
          withHost(host): { backstage+: { lifecycleHooks+: { postStart+: { tcpSocket+: { host: host } } } } },
          withPort(port): { backstage+: { lifecycleHooks+: { postStart+: { tcpSocket+: { port: port } } } } },
        },
        // ExecAction describes a "run in container" action.
        withExec(exec): { backstage+: { lifecycleHooks+: { postStart+: { exec: exec } } } },
        // ExecAction describes a "run in container" action.
        //
        // **Note:** This function merges passed data with existing values
        withExecMixin(exec): { backstage+: { lifecycleHooks+: { postStart+: { exec+: exec } } } },
        // HTTPGetAction describes an action based on HTTP Get requests.
        withHttpGet(httpGet): { backstage+: { lifecycleHooks+: { postStart+: { httpGet: httpGet } } } },
        // HTTPGetAction describes an action based on HTTP Get requests.
        //
        // **Note:** This function merges passed data with existing values
        withHttpGetMixin(httpGet): { backstage+: { lifecycleHooks+: { postStart+: { httpGet+: httpGet } } } },
        // SleepAction describes a "sleep" action.
        withSleep(sleep): { backstage+: { lifecycleHooks+: { postStart+: { sleep: sleep } } } },
        // SleepAction describes a "sleep" action.
        //
        // **Note:** This function merges passed data with existing values
        withSleepMixin(sleep): { backstage+: { lifecycleHooks+: { postStart+: { sleep+: sleep } } } },
        // TCPSocketAction describes an action based on opening a socket
        withTcpSocket(tcpSocket): { backstage+: { lifecycleHooks+: { postStart+: { tcpSocket: tcpSocket } } } },
        // TCPSocketAction describes an action based on opening a socket
        //
        // **Note:** This function merges passed data with existing values
        withTcpSocketMixin(tcpSocket): { backstage+: { lifecycleHooks+: { postStart+: { tcpSocket+: tcpSocket } } } },
      },
      // LifecycleHandler defines a specific action that should be taken in a lifecycle hook. One and only one of the fields, except TCPSocket must be specified.
      preStop: {
        // ExecAction describes a "run in container" action.
        exec: {
          // Transforms each element using the function f.
          mapCommand(f): { backstage+: { lifecycleHooks+: { preStop+: { exec+: { command: std.map(f, super.command) } } } } },
          // Command is the command line to execute inside the container, the working directory for the command  is root ('/') in the container's filesystem. The command is simply exec'd, it is not run inside a shell, so traditional shell instructions ('|', etc) won't work. To use a shell, you need to explicitly call out to that shell. Exit status of 0 is treated as live/healthy and non-zero is unhealthy.
          withCommand(command): { backstage+: { lifecycleHooks+: { preStop+: { exec+: { command: if std.isArray(v=command) then command else [command] } } } } },
          // Command is the command line to execute inside the container, the working directory for the command  is root ('/') in the container's filesystem. The command is simply exec'd, it is not run inside a shell, so traditional shell instructions ('|', etc) won't work. To use a shell, you need to explicitly call out to that shell. Exit status of 0 is treated as live/healthy and non-zero is unhealthy.
          //
          // **Note:** This function appends passed data to existing values
          withCommandMixin(command): { backstage+: { lifecycleHooks+: { preStop+: { exec+: { command+: if std.isArray(v=command) then command else [command] } } } } },
        },
        // HTTPGetAction describes an action based on HTTP Get requests.
        httpGet: {
          // Helpers to construct a single item of `httpHeaders`.
          //
          // Custom headers to set in the request. HTTP allows repeated headers.
          httpHeaders: {
            // The header field name. This will be canonicalized upon output, so case-variant names will be understood as the same header.
            withName(name): { name: name },
            // The header field value
            withValue(value): { value: value },
          },
          // Transforms each element using the function f.
          mapHttpHeaders(f): { backstage+: { lifecycleHooks+: { preStop+: { httpGet+: { httpHeaders: std.map(f, super.httpHeaders) } } } } },
          // Transforms the element whose `name` matches using transformFunc.
          mapHttpHeadersByName(name, transformFunc): { backstage+: { lifecycleHooks+: { preStop+: { httpGet+: { httpHeaders: [if c.name == name then transformFunc(c) else c for c in super.httpHeaders] } } } } },
          // Host name to connect to, defaults to the pod IP. You probably want to set "Host" in httpHeaders instead.
          withHost(host): { backstage+: { lifecycleHooks+: { preStop+: { httpGet+: { host: host } } } } },
          // Custom headers to set in the request. HTTP allows repeated headers.
          withHttpHeaders(httpHeaders): { backstage+: { lifecycleHooks+: { preStop+: { httpGet+: { httpHeaders: if std.isArray(v=httpHeaders) then httpHeaders else [httpHeaders] } } } } },
          // Custom headers to set in the request. HTTP allows repeated headers.
          //
          // **Note:** This function appends passed data to existing values
          withHttpHeadersMixin(httpHeaders): { backstage+: { lifecycleHooks+: { preStop+: { httpGet+: { httpHeaders+: if std.isArray(v=httpHeaders) then httpHeaders else [httpHeaders] } } } } },
          // Path to access on the HTTP server.
          withPath(path): { backstage+: { lifecycleHooks+: { preStop+: { httpGet+: { path: path } } } } },
          withPort(port): { backstage+: { lifecycleHooks+: { preStop+: { httpGet+: { port: port } } } } },
          // Scheme to use for connecting to the host. Defaults to HTTP.
          withScheme(scheme): { backstage+: { lifecycleHooks+: { preStop+: { httpGet+: { scheme: scheme } } } } },
        },
        // SleepAction describes a "sleep" action.
        sleep: {
          // Seconds is the number of seconds to sleep.
          withSeconds(seconds): { backstage+: { lifecycleHooks+: { preStop+: { sleep+: { seconds: seconds } } } } },
        },
        // TCPSocketAction describes an action based on opening a socket
        tcpSocket: {
          // Optional: Host name to connect to, defaults to the pod IP.
          withHost(host): { backstage+: { lifecycleHooks+: { preStop+: { tcpSocket+: { host: host } } } } },
          withPort(port): { backstage+: { lifecycleHooks+: { preStop+: { tcpSocket+: { port: port } } } } },
        },
        // ExecAction describes a "run in container" action.
        withExec(exec): { backstage+: { lifecycleHooks+: { preStop+: { exec: exec } } } },
        // ExecAction describes a "run in container" action.
        //
        // **Note:** This function merges passed data with existing values
        withExecMixin(exec): { backstage+: { lifecycleHooks+: { preStop+: { exec+: exec } } } },
        // HTTPGetAction describes an action based on HTTP Get requests.
        withHttpGet(httpGet): { backstage+: { lifecycleHooks+: { preStop+: { httpGet: httpGet } } } },
        // HTTPGetAction describes an action based on HTTP Get requests.
        //
        // **Note:** This function merges passed data with existing values
        withHttpGetMixin(httpGet): { backstage+: { lifecycleHooks+: { preStop+: { httpGet+: httpGet } } } },
        // SleepAction describes a "sleep" action.
        withSleep(sleep): { backstage+: { lifecycleHooks+: { preStop+: { sleep: sleep } } } },
        // SleepAction describes a "sleep" action.
        //
        // **Note:** This function merges passed data with existing values
        withSleepMixin(sleep): { backstage+: { lifecycleHooks+: { preStop+: { sleep+: sleep } } } },
        // TCPSocketAction describes an action based on opening a socket
        withTcpSocket(tcpSocket): { backstage+: { lifecycleHooks+: { preStop+: { tcpSocket: tcpSocket } } } },
        // TCPSocketAction describes an action based on opening a socket
        //
        // **Note:** This function merges passed data with existing values
        withTcpSocketMixin(tcpSocket): { backstage+: { lifecycleHooks+: { preStop+: { tcpSocket+: tcpSocket } } } },
      },
      // LifecycleHandler defines a specific action that should be taken in a lifecycle hook. One and only one of the fields, except TCPSocket must be specified.
      withPostStart(postStart): { backstage+: { lifecycleHooks+: { postStart: postStart } } },
      // LifecycleHandler defines a specific action that should be taken in a lifecycle hook. One and only one of the fields, except TCPSocket must be specified.
      //
      // **Note:** This function merges passed data with existing values
      withPostStartMixin(postStart): { backstage+: { lifecycleHooks+: { postStart+: postStart } } },
      // LifecycleHandler defines a specific action that should be taken in a lifecycle hook. One and only one of the fields, except TCPSocket must be specified.
      withPreStop(preStop): { backstage+: { lifecycleHooks+: { preStop: preStop } } },
      // LifecycleHandler defines a specific action that should be taken in a lifecycle hook. One and only one of the fields, except TCPSocket must be specified.
      //
      // **Note:** This function merges passed data with existing values
      withPreStopMixin(preStop): { backstage+: { lifecycleHooks+: { preStop+: preStop } } },
      // StopSignal defines which signal will be sent to a container when it is being stopped. If not specified, the default is defined by the container runtime in use. StopSignal can only be set for Pods with a non-empty .spec.os.name
      withStopSignal(stopSignal): { backstage+: { lifecycleHooks+: { stopSignal: stopSignal } } },
    },
    // Probe describes a health check to be performed against a container to determine whether it is alive or ready to receive traffic.
    livenessProbe: {
      // ExecAction describes a "run in container" action.
      exec: {
        // Transforms each element using the function f.
        mapCommand(f): { backstage+: { livenessProbe+: { exec+: { command: std.map(f, super.command) } } } },
        // Command is the command line to execute inside the container, the working directory for the command  is root ('/') in the container's filesystem. The command is simply exec'd, it is not run inside a shell, so traditional shell instructions ('|', etc) won't work. To use a shell, you need to explicitly call out to that shell. Exit status of 0 is treated as live/healthy and non-zero is unhealthy.
        withCommand(command): { backstage+: { livenessProbe+: { exec+: { command: if std.isArray(v=command) then command else [command] } } } },
        // Command is the command line to execute inside the container, the working directory for the command  is root ('/') in the container's filesystem. The command is simply exec'd, it is not run inside a shell, so traditional shell instructions ('|', etc) won't work. To use a shell, you need to explicitly call out to that shell. Exit status of 0 is treated as live/healthy and non-zero is unhealthy.
        //
        // **Note:** This function appends passed data to existing values
        withCommandMixin(command): { backstage+: { livenessProbe+: { exec+: { command+: if std.isArray(v=command) then command else [command] } } } },
      },
      // GRPCAction specifies an action involving a GRPC service.
      grpc: {
        // Port number of the gRPC service. Number must be in the range 1 to 65535.
        withPort(port): { backstage+: { livenessProbe+: { grpc+: { port: port } } } },
        // Service is the name of the service to place in the gRPC HealthCheckRequest (see https://github.com/grpc/grpc/blob/master/doc/health-checking.md).
        //
        // If this is not specified, the default behavior is defined by gRPC.
        withService(service): { backstage+: { livenessProbe+: { grpc+: { service: service } } } },
      },
      // HTTPGetAction describes an action based on HTTP Get requests.
      httpGet: {
        // Helpers to construct a single item of `httpHeaders`.
        //
        // Custom headers to set in the request. HTTP allows repeated headers.
        httpHeaders: {
          // The header field name. This will be canonicalized upon output, so case-variant names will be understood as the same header.
          withName(name): { name: name },
          // The header field value
          withValue(value): { value: value },
        },
        // Transforms each element using the function f.
        mapHttpHeaders(f): { backstage+: { livenessProbe+: { httpGet+: { httpHeaders: std.map(f, super.httpHeaders) } } } },
        // Transforms the element whose `name` matches using transformFunc.
        mapHttpHeadersByName(name, transformFunc): { backstage+: { livenessProbe+: { httpGet+: { httpHeaders: [if c.name == name then transformFunc(c) else c for c in super.httpHeaders] } } } },
        // Host name to connect to, defaults to the pod IP. You probably want to set "Host" in httpHeaders instead.
        withHost(host): { backstage+: { livenessProbe+: { httpGet+: { host: host } } } },
        // Custom headers to set in the request. HTTP allows repeated headers.
        withHttpHeaders(httpHeaders): { backstage+: { livenessProbe+: { httpGet+: { httpHeaders: if std.isArray(v=httpHeaders) then httpHeaders else [httpHeaders] } } } },
        // Custom headers to set in the request. HTTP allows repeated headers.
        //
        // **Note:** This function appends passed data to existing values
        withHttpHeadersMixin(httpHeaders): { backstage+: { livenessProbe+: { httpGet+: { httpHeaders+: if std.isArray(v=httpHeaders) then httpHeaders else [httpHeaders] } } } },
        // Path to access on the HTTP server.
        withPath(path): { backstage+: { livenessProbe+: { httpGet+: { path: path } } } },
        withPort(port): { backstage+: { livenessProbe+: { httpGet+: { port: port } } } },
        // Scheme to use for connecting to the host. Defaults to HTTP.
        withScheme(scheme): { backstage+: { livenessProbe+: { httpGet+: { scheme: scheme } } } },
      },
      // TCPSocketAction describes an action based on opening a socket
      tcpSocket: {
        // Optional: Host name to connect to, defaults to the pod IP.
        withHost(host): { backstage+: { livenessProbe+: { tcpSocket+: { host: host } } } },
        withPort(port): { backstage+: { livenessProbe+: { tcpSocket+: { port: port } } } },
      },
      // ExecAction describes a "run in container" action.
      withExec(exec): { backstage+: { livenessProbe+: { exec: exec } } },
      // ExecAction describes a "run in container" action.
      //
      // **Note:** This function merges passed data with existing values
      withExecMixin(exec): { backstage+: { livenessProbe+: { exec+: exec } } },
      // Minimum consecutive failures for the probe to be considered failed after having succeeded. Defaults to 3. Minimum value is 1.
      withFailureThreshold(failureThreshold): { backstage+: { livenessProbe+: { failureThreshold: failureThreshold } } },
      // GRPCAction specifies an action involving a GRPC service.
      withGrpc(grpc): { backstage+: { livenessProbe+: { grpc: grpc } } },
      // GRPCAction specifies an action involving a GRPC service.
      //
      // **Note:** This function merges passed data with existing values
      withGrpcMixin(grpc): { backstage+: { livenessProbe+: { grpc+: grpc } } },
      // HTTPGetAction describes an action based on HTTP Get requests.
      withHttpGet(httpGet): { backstage+: { livenessProbe+: { httpGet: httpGet } } },
      // HTTPGetAction describes an action based on HTTP Get requests.
      //
      // **Note:** This function merges passed data with existing values
      withHttpGetMixin(httpGet): { backstage+: { livenessProbe+: { httpGet+: httpGet } } },
      // Number of seconds after the container has started before liveness probes are initiated. More info: https://kubernetes.io/docs/concepts/workloads/pods/pod-lifecycle#container-probes
      withInitialDelaySeconds(initialDelaySeconds): { backstage+: { livenessProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // How often (in seconds) to perform the probe. Default to 10 seconds. Minimum value is 1.
      withPeriodSeconds(periodSeconds): { backstage+: { livenessProbe+: { periodSeconds: periodSeconds } } },
      // Minimum consecutive successes for the probe to be considered successful after having failed. Defaults to 1. Must be 1 for liveness and startup. Minimum value is 1.
      withSuccessThreshold(successThreshold): { backstage+: { livenessProbe+: { successThreshold: successThreshold } } },
      // TCPSocketAction describes an action based on opening a socket
      withTcpSocket(tcpSocket): { backstage+: { livenessProbe+: { tcpSocket: tcpSocket } } },
      // TCPSocketAction describes an action based on opening a socket
      //
      // **Note:** This function merges passed data with existing values
      withTcpSocketMixin(tcpSocket): { backstage+: { livenessProbe+: { tcpSocket+: tcpSocket } } },
      // Optional duration in seconds the pod needs to terminate gracefully upon probe failure. The grace period is the duration in seconds after the processes running in the pod are sent a termination signal and the time when the processes are forcibly halted with a kill signal. Set this value longer than the expected cleanup time for your process. If this value is nil, the pod's terminationGracePeriodSeconds will be used. Otherwise, this value overrides the value provided by the pod spec. Value must be non-negative integer. The value zero indicates stop immediately via the kill signal (no opportunity to shut down). This is a beta field and requires enabling ProbeTerminationGracePeriod feature gate. Minimum value is 1. spec.terminationGracePeriodSeconds is used if unset.
      withTerminationGracePeriodSeconds(terminationGracePeriodSeconds): { backstage+: { livenessProbe+: { terminationGracePeriodSeconds: terminationGracePeriodSeconds } } },
      // Number of seconds after which the probe times out. Defaults to 1 second. Minimum value is 1. More info: https://kubernetes.io/docs/concepts/workloads/pods/pod-lifecycle#container-probes
      withTimeoutSeconds(timeoutSeconds): { backstage+: { livenessProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    // Transforms each element using the function f.
    mapArgs(f): { backstage+: { args: std.map(f, super.args) } },
    // Transforms each element using the function f.
    mapCommand(f): { backstage+: { command: std.map(f, super.command) } },
    // Transforms each element using the function f.
    mapExtraAppConfig(f): { backstage+: { extraAppConfig: std.map(f, super.extraAppConfig) } },
    // Transforms each element using the function f.
    mapExtraContainers(f): { backstage+: { extraContainers: std.map(f, super.extraContainers) } },
    // Transforms the element whose `name` matches using transformFunc.
    mapExtraContainersByName(name, transformFunc): { backstage+: { extraContainers: [if c.name == name then transformFunc(c) else c for c in super.extraContainers] } },
    // Transforms each element using the function f.
    mapExtraEnvVars(f): { backstage+: { extraEnvVars: std.map(f, super.extraEnvVars) } },
    // Transforms the element whose `name` matches using transformFunc.
    mapExtraEnvVarsByName(name, transformFunc): { backstage+: { extraEnvVars: [if c.name == name then transformFunc(c) else c for c in super.extraEnvVars] } },
    // Transforms each element using the function f.
    mapExtraEnvVarsCM(f): { backstage+: { extraEnvVarsCM: std.map(f, super.extraEnvVarsCM) } },
    // Transforms each element using the function f.
    mapExtraEnvVarsSecrets(f): { backstage+: { extraEnvVarsSecrets: std.map(f, super.extraEnvVarsSecrets) } },
    // Transforms each element using the function f.
    mapExtraPorts(f): { backstage+: { extraPorts: std.map(f, super.extraPorts) } },
    // Transforms the element whose `name` matches using transformFunc.
    mapExtraPortsByName(name, transformFunc): { backstage+: { extraPorts: [if c.name == name then transformFunc(c) else c for c in super.extraPorts] } },
    // Transforms each element using the function f.
    mapExtraVolumeMounts(f): { backstage+: { extraVolumeMounts: std.map(f, super.extraVolumeMounts) } },
    // Transforms the element whose `name` matches using transformFunc.
    mapExtraVolumeMountsByName(name, transformFunc): { backstage+: { extraVolumeMounts: [if c.name == name then transformFunc(c) else c for c in super.extraVolumeMounts] } },
    // Transforms each element using the function f.
    mapExtraVolumes(f): { backstage+: { extraVolumes: std.map(f, super.extraVolumes) } },
    // Transforms the element whose `name` matches using transformFunc.
    mapExtraVolumesByName(name, transformFunc): { backstage+: { extraVolumes: [if c.name == name then transformFunc(c) else c for c in super.extraVolumes] } },
    // Transforms each element using the function f.
    mapHostAliases(f): { backstage+: { hostAliases: std.map(f, super.hostAliases) } },
    // Transforms each element using the function f.
    mapInitContainers(f): { backstage+: { initContainers: std.map(f, super.initContainers) } },
    // Transforms the element whose `name` matches using transformFunc.
    mapInitContainersByName(name, transformFunc): { backstage+: { initContainers: [if c.name == name then transformFunc(c) else c for c in super.initContainers] } },
    // Transforms each element using the function f.
    mapTolerations(f): { backstage+: { tolerations: std.map(f, super.tolerations) } },
    // Transforms each element using the function f.
    mapTopologySpreadConstraints(f): { backstage+: { topologySpreadConstraints: std.map(f, super.topologySpreadConstraints) } },
    // PDB parameters
    pdb: {
      // Backstage PDB: Create a PDB
      //
      // Default: `false`
      withCreate(create): { backstage+: { pdb+: { create: create } } },
      // Backstage PDB maxUnavailable
      //
      // Default: `""`
      withMaxUnavailable(maxUnavailable): { backstage+: { pdb+: { maxUnavailable: maxUnavailable } } },
      // Backstage PDB minAvailable
      //
      // Default: `""`
      withMinAvailable(minAvailable): { backstage+: { pdb+: { minAvailable: minAvailable } } },
    },
    // SecurityContext holds security configuration that will be applied to a container. Some fields are present in both SecurityContext and PodSecurityContext.  When both are set, the values in SecurityContext take precedence.
    podSecurityContext: {
      // AppArmorProfile defines a pod or container's AppArmor settings.
      appArmorProfile: {
        // localhostProfile indicates a profile loaded on the node that should be used. The profile must be preconfigured on the node to work. Must match the loaded name of the profile. Must be set if and only if type is "Localhost".
        withLocalhostProfile(localhostProfile): { backstage+: { podSecurityContext+: { appArmorProfile+: { localhostProfile: localhostProfile } } } },
        // type indicates which kind of AppArmor profile will be applied. Valid options are:
        //   Localhost - a profile pre-loaded on the node.
        //   RuntimeDefault - the container runtime's default profile.
        //   Unconfined - no AppArmor enforcement.
        withType(type): { backstage+: { podSecurityContext+: { appArmorProfile+: { type: type } } } },
      },
      // Adds and removes POSIX capabilities from running containers.
      capabilities: {
        // Transforms each element using the function f.
        mapAdd(f): { backstage+: { podSecurityContext+: { capabilities+: { add: std.map(f, super.add) } } } },
        // Transforms each element using the function f.
        mapDrop(f): { backstage+: { podSecurityContext+: { capabilities+: { drop: std.map(f, super.drop) } } } },
        // Added capabilities
        withAdd(add): { backstage+: { podSecurityContext+: { capabilities+: { add: if std.isArray(v=add) then add else [add] } } } },
        // Added capabilities
        //
        // **Note:** This function appends passed data to existing values
        withAddMixin(add): { backstage+: { podSecurityContext+: { capabilities+: { add+: if std.isArray(v=add) then add else [add] } } } },
        // Removed capabilities
        withDrop(drop): { backstage+: { podSecurityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } } },
        // Removed capabilities
        //
        // **Note:** This function appends passed data to existing values
        withDropMixin(drop): { backstage+: { podSecurityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } } },
      },
      // SELinuxOptions are the labels to be applied to the container
      seLinuxOptions: {
        // Level is SELinux level label that applies to the container.
        withLevel(level): { backstage+: { podSecurityContext+: { seLinuxOptions+: { level: level } } } },
        // Role is a SELinux role label that applies to the container.
        withRole(role): { backstage+: { podSecurityContext+: { seLinuxOptions+: { role: role } } } },
        // Type is a SELinux type label that applies to the container.
        withType(type): { backstage+: { podSecurityContext+: { seLinuxOptions+: { type: type } } } },
        // User is a SELinux user label that applies to the container.
        withUser(user): { backstage+: { podSecurityContext+: { seLinuxOptions+: { user: user } } } },
      },
      // SeccompProfile defines a pod/container's seccomp profile settings. Only one profile source may be set.
      seccompProfile: {
        // localhostProfile indicates a profile defined in a file on the node should be used. The profile must be preconfigured on the node to work. Must be a descending path, relative to the kubelet's configured seccomp profile location. Must be set if type is "Localhost". Must NOT be set for any other type.
        withLocalhostProfile(localhostProfile): { backstage+: { podSecurityContext+: { seccompProfile+: { localhostProfile: localhostProfile } } } },
        // type indicates which kind of seccomp profile will be applied. Valid options are:
        //
        // Localhost - a profile defined in a file on the node should be used. RuntimeDefault - the container runtime default profile should be used. Unconfined - no profile should be applied.
        withType(type): { backstage+: { podSecurityContext+: { seccompProfile+: { type: type } } } },
      },
      // WindowsSecurityContextOptions contain Windows-specific options and credentials.
      windowsOptions: {
        // GMSACredentialSpec is where the GMSA admission webhook (https://github.com/kubernetes-sigs/windows-gmsa) inlines the contents of the GMSA credential spec named by the GMSACredentialSpecName field.
        withGmsaCredentialSpec(gmsaCredentialSpec): { backstage+: { podSecurityContext+: { windowsOptions+: { gmsaCredentialSpec: gmsaCredentialSpec } } } },
        // GMSACredentialSpecName is the name of the GMSA credential spec to use.
        withGmsaCredentialSpecName(gmsaCredentialSpecName): { backstage+: { podSecurityContext+: { windowsOptions+: { gmsaCredentialSpecName: gmsaCredentialSpecName } } } },
        // HostProcess determines if a container should be run as a 'Host Process' container. All of a Pod's containers must have the same effective HostProcess value (it is not allowed to have a mix of HostProcess containers and non-HostProcess containers). In addition, if HostProcess is true then HostNetwork must also be set to true.
        withHostProcess(hostProcess): { backstage+: { podSecurityContext+: { windowsOptions+: { hostProcess: hostProcess } } } },
        // The UserName in Windows to run the entrypoint of the container process. Defaults to the user specified in image metadata if unspecified. May also be set in PodSecurityContext. If set in both SecurityContext and PodSecurityContext, the value specified in SecurityContext takes precedence.
        withRunAsUserName(runAsUserName): { backstage+: { podSecurityContext+: { windowsOptions+: { runAsUserName: runAsUserName } } } },
      },
      // AllowPrivilegeEscalation controls whether a process can gain more privileges than its parent process. This bool directly controls if the no_new_privs flag will be set on the container process. AllowPrivilegeEscalation is true always when the container is: 1) run as Privileged 2) has CAP_SYS_ADMIN Note that this field cannot be set when spec.os.name is windows.
      withAllowPrivilegeEscalation(allowPrivilegeEscalation): { backstage+: { podSecurityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } } },
      // AppArmorProfile defines a pod or container's AppArmor settings.
      withAppArmorProfile(appArmorProfile): { backstage+: { podSecurityContext+: { appArmorProfile: appArmorProfile } } },
      // AppArmorProfile defines a pod or container's AppArmor settings.
      //
      // **Note:** This function merges passed data with existing values
      withAppArmorProfileMixin(appArmorProfile): { backstage+: { podSecurityContext+: { appArmorProfile+: appArmorProfile } } },
      // Adds and removes POSIX capabilities from running containers.
      withCapabilities(capabilities): { backstage+: { podSecurityContext+: { capabilities: capabilities } } },
      // Adds and removes POSIX capabilities from running containers.
      //
      // **Note:** This function merges passed data with existing values
      withCapabilitiesMixin(capabilities): { backstage+: { podSecurityContext+: { capabilities+: capabilities } } },
      // Run container in privileged mode. Processes in privileged containers are essentially equivalent to root on the host. Defaults to false. Note that this field cannot be set when spec.os.name is windows.
      withPrivileged(privileged): { backstage+: { podSecurityContext+: { privileged: privileged } } },
      // procMount denotes the type of proc mount to use for the containers. The default value is Default which uses the container runtime defaults for readonly paths and masked paths. This requires the ProcMountType feature flag to be enabled. Note that this field cannot be set when spec.os.name is windows.
      withProcMount(procMount): { backstage+: { podSecurityContext+: { procMount: procMount } } },
      // Whether this container has a read-only root filesystem. Default is false. Note that this field cannot be set when spec.os.name is windows.
      withReadOnlyRootFilesystem(readOnlyRootFilesystem): { backstage+: { podSecurityContext+: { readOnlyRootFilesystem: readOnlyRootFilesystem } } },
      // The GID to run the entrypoint of the container process. Uses runtime default if unset. May also be set in PodSecurityContext.  If set in both SecurityContext and PodSecurityContext, the value specified in SecurityContext takes precedence. Note that this field cannot be set when spec.os.name is windows.
      withRunAsGroup(runAsGroup): { backstage+: { podSecurityContext+: { runAsGroup: runAsGroup } } },
      // Indicates that the container must run as a non-root user. If true, the Kubelet will validate the image at runtime to ensure that it does not run as UID 0 (root) and fail to start the container if it does. If unset or false, no such validation will be performed. May also be set in PodSecurityContext.  If set in both SecurityContext and PodSecurityContext, the value specified in SecurityContext takes precedence.
      withRunAsNonRoot(runAsNonRoot): { backstage+: { podSecurityContext+: { runAsNonRoot: runAsNonRoot } } },
      // The UID to run the entrypoint of the container process. Defaults to user specified in image metadata if unspecified. May also be set in PodSecurityContext.  If set in both SecurityContext and PodSecurityContext, the value specified in SecurityContext takes precedence. Note that this field cannot be set when spec.os.name is windows.
      withRunAsUser(runAsUser): { backstage+: { podSecurityContext+: { runAsUser: runAsUser } } },
      // SELinuxOptions are the labels to be applied to the container
      withSeLinuxOptions(seLinuxOptions): { backstage+: { podSecurityContext+: { seLinuxOptions: seLinuxOptions } } },
      // SELinuxOptions are the labels to be applied to the container
      //
      // **Note:** This function merges passed data with existing values
      withSeLinuxOptionsMixin(seLinuxOptions): { backstage+: { podSecurityContext+: { seLinuxOptions+: seLinuxOptions } } },
      // SeccompProfile defines a pod/container's seccomp profile settings. Only one profile source may be set.
      withSeccompProfile(seccompProfile): { backstage+: { podSecurityContext+: { seccompProfile: seccompProfile } } },
      // SeccompProfile defines a pod/container's seccomp profile settings. Only one profile source may be set.
      //
      // **Note:** This function merges passed data with existing values
      withSeccompProfileMixin(seccompProfile): { backstage+: { podSecurityContext+: { seccompProfile+: seccompProfile } } },
      // WindowsSecurityContextOptions contain Windows-specific options and credentials.
      withWindowsOptions(windowsOptions): { backstage+: { podSecurityContext+: { windowsOptions: windowsOptions } } },
      // WindowsSecurityContextOptions contain Windows-specific options and credentials.
      //
      // **Note:** This function merges passed data with existing values
      withWindowsOptionsMixin(windowsOptions): { backstage+: { podSecurityContext+: { windowsOptions+: windowsOptions } } },
    },
    // Probe describes a health check to be performed against a container to determine whether it is alive or ready to receive traffic.
    readinessProbe: {
      // ExecAction describes a "run in container" action.
      exec: {
        // Transforms each element using the function f.
        mapCommand(f): { backstage+: { readinessProbe+: { exec+: { command: std.map(f, super.command) } } } },
        // Command is the command line to execute inside the container, the working directory for the command  is root ('/') in the container's filesystem. The command is simply exec'd, it is not run inside a shell, so traditional shell instructions ('|', etc) won't work. To use a shell, you need to explicitly call out to that shell. Exit status of 0 is treated as live/healthy and non-zero is unhealthy.
        withCommand(command): { backstage+: { readinessProbe+: { exec+: { command: if std.isArray(v=command) then command else [command] } } } },
        // Command is the command line to execute inside the container, the working directory for the command  is root ('/') in the container's filesystem. The command is simply exec'd, it is not run inside a shell, so traditional shell instructions ('|', etc) won't work. To use a shell, you need to explicitly call out to that shell. Exit status of 0 is treated as live/healthy and non-zero is unhealthy.
        //
        // **Note:** This function appends passed data to existing values
        withCommandMixin(command): { backstage+: { readinessProbe+: { exec+: { command+: if std.isArray(v=command) then command else [command] } } } },
      },
      // GRPCAction specifies an action involving a GRPC service.
      grpc: {
        // Port number of the gRPC service. Number must be in the range 1 to 65535.
        withPort(port): { backstage+: { readinessProbe+: { grpc+: { port: port } } } },
        // Service is the name of the service to place in the gRPC HealthCheckRequest (see https://github.com/grpc/grpc/blob/master/doc/health-checking.md).
        //
        // If this is not specified, the default behavior is defined by gRPC.
        withService(service): { backstage+: { readinessProbe+: { grpc+: { service: service } } } },
      },
      // HTTPGetAction describes an action based on HTTP Get requests.
      httpGet: {
        // Helpers to construct a single item of `httpHeaders`.
        //
        // Custom headers to set in the request. HTTP allows repeated headers.
        httpHeaders: {
          // The header field name. This will be canonicalized upon output, so case-variant names will be understood as the same header.
          withName(name): { name: name },
          // The header field value
          withValue(value): { value: value },
        },
        // Transforms each element using the function f.
        mapHttpHeaders(f): { backstage+: { readinessProbe+: { httpGet+: { httpHeaders: std.map(f, super.httpHeaders) } } } },
        // Transforms the element whose `name` matches using transformFunc.
        mapHttpHeadersByName(name, transformFunc): { backstage+: { readinessProbe+: { httpGet+: { httpHeaders: [if c.name == name then transformFunc(c) else c for c in super.httpHeaders] } } } },
        // Host name to connect to, defaults to the pod IP. You probably want to set "Host" in httpHeaders instead.
        withHost(host): { backstage+: { readinessProbe+: { httpGet+: { host: host } } } },
        // Custom headers to set in the request. HTTP allows repeated headers.
        withHttpHeaders(httpHeaders): { backstage+: { readinessProbe+: { httpGet+: { httpHeaders: if std.isArray(v=httpHeaders) then httpHeaders else [httpHeaders] } } } },
        // Custom headers to set in the request. HTTP allows repeated headers.
        //
        // **Note:** This function appends passed data to existing values
        withHttpHeadersMixin(httpHeaders): { backstage+: { readinessProbe+: { httpGet+: { httpHeaders+: if std.isArray(v=httpHeaders) then httpHeaders else [httpHeaders] } } } },
        // Path to access on the HTTP server.
        withPath(path): { backstage+: { readinessProbe+: { httpGet+: { path: path } } } },
        withPort(port): { backstage+: { readinessProbe+: { httpGet+: { port: port } } } },
        // Scheme to use for connecting to the host. Defaults to HTTP.
        withScheme(scheme): { backstage+: { readinessProbe+: { httpGet+: { scheme: scheme } } } },
      },
      // TCPSocketAction describes an action based on opening a socket
      tcpSocket: {
        // Optional: Host name to connect to, defaults to the pod IP.
        withHost(host): { backstage+: { readinessProbe+: { tcpSocket+: { host: host } } } },
        withPort(port): { backstage+: { readinessProbe+: { tcpSocket+: { port: port } } } },
      },
      // ExecAction describes a "run in container" action.
      withExec(exec): { backstage+: { readinessProbe+: { exec: exec } } },
      // ExecAction describes a "run in container" action.
      //
      // **Note:** This function merges passed data with existing values
      withExecMixin(exec): { backstage+: { readinessProbe+: { exec+: exec } } },
      // Minimum consecutive failures for the probe to be considered failed after having succeeded. Defaults to 3. Minimum value is 1.
      withFailureThreshold(failureThreshold): { backstage+: { readinessProbe+: { failureThreshold: failureThreshold } } },
      // GRPCAction specifies an action involving a GRPC service.
      withGrpc(grpc): { backstage+: { readinessProbe+: { grpc: grpc } } },
      // GRPCAction specifies an action involving a GRPC service.
      //
      // **Note:** This function merges passed data with existing values
      withGrpcMixin(grpc): { backstage+: { readinessProbe+: { grpc+: grpc } } },
      // HTTPGetAction describes an action based on HTTP Get requests.
      withHttpGet(httpGet): { backstage+: { readinessProbe+: { httpGet: httpGet } } },
      // HTTPGetAction describes an action based on HTTP Get requests.
      //
      // **Note:** This function merges passed data with existing values
      withHttpGetMixin(httpGet): { backstage+: { readinessProbe+: { httpGet+: httpGet } } },
      // Number of seconds after the container has started before liveness probes are initiated. More info: https://kubernetes.io/docs/concepts/workloads/pods/pod-lifecycle#container-probes
      withInitialDelaySeconds(initialDelaySeconds): { backstage+: { readinessProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // How often (in seconds) to perform the probe. Default to 10 seconds. Minimum value is 1.
      withPeriodSeconds(periodSeconds): { backstage+: { readinessProbe+: { periodSeconds: periodSeconds } } },
      // Minimum consecutive successes for the probe to be considered successful after having failed. Defaults to 1. Must be 1 for liveness and startup. Minimum value is 1.
      withSuccessThreshold(successThreshold): { backstage+: { readinessProbe+: { successThreshold: successThreshold } } },
      // TCPSocketAction describes an action based on opening a socket
      withTcpSocket(tcpSocket): { backstage+: { readinessProbe+: { tcpSocket: tcpSocket } } },
      // TCPSocketAction describes an action based on opening a socket
      //
      // **Note:** This function merges passed data with existing values
      withTcpSocketMixin(tcpSocket): { backstage+: { readinessProbe+: { tcpSocket+: tcpSocket } } },
      // Optional duration in seconds the pod needs to terminate gracefully upon probe failure. The grace period is the duration in seconds after the processes running in the pod are sent a termination signal and the time when the processes are forcibly halted with a kill signal. Set this value longer than the expected cleanup time for your process. If this value is nil, the pod's terminationGracePeriodSeconds will be used. Otherwise, this value overrides the value provided by the pod spec. Value must be non-negative integer. The value zero indicates stop immediately via the kill signal (no opportunity to shut down). This is a beta field and requires enabling ProbeTerminationGracePeriod feature gate. Minimum value is 1. spec.terminationGracePeriodSeconds is used if unset.
      withTerminationGracePeriodSeconds(terminationGracePeriodSeconds): { backstage+: { readinessProbe+: { terminationGracePeriodSeconds: terminationGracePeriodSeconds } } },
      // Number of seconds after which the probe times out. Defaults to 1 second. Minimum value is 1. More info: https://kubernetes.io/docs/concepts/workloads/pods/pod-lifecycle#container-probes
      withTimeoutSeconds(timeoutSeconds): { backstage+: { readinessProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    // ResourceRequirements describes the compute resource requirements.
    resources: {
      // Helpers to construct a single item of `claims`.
      //
      // Claims lists the names of resources, defined in spec.resourceClaims, that are used by this container.
      //
      // This is an alpha field and requires enabling the DynamicResourceAllocation feature gate.
      //
      // This field is immutable. It can only be set for containers.
      claims: {
        // Name must match the name of one entry in pod.spec.resourceClaims of the Pod where this field is used. It makes that resource available inside a container.
        withName(name): { name: name },
        // Request is the name chosen for a request in the referenced claim. If empty, everything from the claim is made available, otherwise only the result of this request.
        withRequest(request): { request: request },
      },
      // Transforms each element using the function f.
      mapClaims(f): { backstage+: { resources+: { claims: std.map(f, super.claims) } } },
      // Transforms the element whose `name` matches using transformFunc.
      mapClaimsByName(name, transformFunc): { backstage+: { resources+: { claims: [if c.name == name then transformFunc(c) else c for c in super.claims] } } },
      // Claims lists the names of resources, defined in spec.resourceClaims, that are used by this container.
      //
      // This is an alpha field and requires enabling the DynamicResourceAllocation feature gate.
      //
      // This field is immutable. It can only be set for containers.
      withClaims(claims): { backstage+: { resources+: { claims: if std.isArray(v=claims) then claims else [claims] } } },
      // Claims lists the names of resources, defined in spec.resourceClaims, that are used by this container.
      //
      // This is an alpha field and requires enabling the DynamicResourceAllocation feature gate.
      //
      // This field is immutable. It can only be set for containers.
      //
      // **Note:** This function appends passed data to existing values
      withClaimsMixin(claims): { backstage+: { resources+: { claims+: if std.isArray(v=claims) then claims else [claims] } } },
      // Limits describes the maximum amount of compute resources allowed. More info: https://kubernetes.io/docs/concepts/configuration/manage-resources-containers/
      withLimits(limits): { backstage+: { resources+: { limits: limits } } },
      // Limits describes the maximum amount of compute resources allowed. More info: https://kubernetes.io/docs/concepts/configuration/manage-resources-containers/
      //
      // **Note:** This function merges passed data with existing values
      withLimitsMixin(limits): { backstage+: { resources+: { limits+: limits } } },
      // Requests describes the minimum amount of compute resources required. If Requests is omitted for a container, it defaults to Limits if that is explicitly specified, otherwise to an implementation-defined value. Requests cannot exceed Limits. More info: https://kubernetes.io/docs/concepts/configuration/manage-resources-containers/
      withRequests(requests): { backstage+: { resources+: { requests: requests } } },
      // Requests describes the minimum amount of compute resources required. If Requests is omitted for a container, it defaults to Limits if that is explicitly specified, otherwise to an implementation-defined value. Requests cannot exceed Limits. More info: https://kubernetes.io/docs/concepts/configuration/manage-resources-containers/
      //
      // **Note:** This function merges passed data with existing values
      withRequestsMixin(requests): { backstage+: { resources+: { requests+: requests } } },
    },
    // Probe describes a health check to be performed against a container to determine whether it is alive or ready to receive traffic.
    startupProbe: {
      // ExecAction describes a "run in container" action.
      exec: {
        // Transforms each element using the function f.
        mapCommand(f): { backstage+: { startupProbe+: { exec+: { command: std.map(f, super.command) } } } },
        // Command is the command line to execute inside the container, the working directory for the command  is root ('/') in the container's filesystem. The command is simply exec'd, it is not run inside a shell, so traditional shell instructions ('|', etc) won't work. To use a shell, you need to explicitly call out to that shell. Exit status of 0 is treated as live/healthy and non-zero is unhealthy.
        withCommand(command): { backstage+: { startupProbe+: { exec+: { command: if std.isArray(v=command) then command else [command] } } } },
        // Command is the command line to execute inside the container, the working directory for the command  is root ('/') in the container's filesystem. The command is simply exec'd, it is not run inside a shell, so traditional shell instructions ('|', etc) won't work. To use a shell, you need to explicitly call out to that shell. Exit status of 0 is treated as live/healthy and non-zero is unhealthy.
        //
        // **Note:** This function appends passed data to existing values
        withCommandMixin(command): { backstage+: { startupProbe+: { exec+: { command+: if std.isArray(v=command) then command else [command] } } } },
      },
      // GRPCAction specifies an action involving a GRPC service.
      grpc: {
        // Port number of the gRPC service. Number must be in the range 1 to 65535.
        withPort(port): { backstage+: { startupProbe+: { grpc+: { port: port } } } },
        // Service is the name of the service to place in the gRPC HealthCheckRequest (see https://github.com/grpc/grpc/blob/master/doc/health-checking.md).
        //
        // If this is not specified, the default behavior is defined by gRPC.
        withService(service): { backstage+: { startupProbe+: { grpc+: { service: service } } } },
      },
      // HTTPGetAction describes an action based on HTTP Get requests.
      httpGet: {
        // Helpers to construct a single item of `httpHeaders`.
        //
        // Custom headers to set in the request. HTTP allows repeated headers.
        httpHeaders: {
          // The header field name. This will be canonicalized upon output, so case-variant names will be understood as the same header.
          withName(name): { name: name },
          // The header field value
          withValue(value): { value: value },
        },
        // Transforms each element using the function f.
        mapHttpHeaders(f): { backstage+: { startupProbe+: { httpGet+: { httpHeaders: std.map(f, super.httpHeaders) } } } },
        // Transforms the element whose `name` matches using transformFunc.
        mapHttpHeadersByName(name, transformFunc): { backstage+: { startupProbe+: { httpGet+: { httpHeaders: [if c.name == name then transformFunc(c) else c for c in super.httpHeaders] } } } },
        // Host name to connect to, defaults to the pod IP. You probably want to set "Host" in httpHeaders instead.
        withHost(host): { backstage+: { startupProbe+: { httpGet+: { host: host } } } },
        // Custom headers to set in the request. HTTP allows repeated headers.
        withHttpHeaders(httpHeaders): { backstage+: { startupProbe+: { httpGet+: { httpHeaders: if std.isArray(v=httpHeaders) then httpHeaders else [httpHeaders] } } } },
        // Custom headers to set in the request. HTTP allows repeated headers.
        //
        // **Note:** This function appends passed data to existing values
        withHttpHeadersMixin(httpHeaders): { backstage+: { startupProbe+: { httpGet+: { httpHeaders+: if std.isArray(v=httpHeaders) then httpHeaders else [httpHeaders] } } } },
        // Path to access on the HTTP server.
        withPath(path): { backstage+: { startupProbe+: { httpGet+: { path: path } } } },
        withPort(port): { backstage+: { startupProbe+: { httpGet+: { port: port } } } },
        // Scheme to use for connecting to the host. Defaults to HTTP.
        withScheme(scheme): { backstage+: { startupProbe+: { httpGet+: { scheme: scheme } } } },
      },
      // TCPSocketAction describes an action based on opening a socket
      tcpSocket: {
        // Optional: Host name to connect to, defaults to the pod IP.
        withHost(host): { backstage+: { startupProbe+: { tcpSocket+: { host: host } } } },
        withPort(port): { backstage+: { startupProbe+: { tcpSocket+: { port: port } } } },
      },
      // ExecAction describes a "run in container" action.
      withExec(exec): { backstage+: { startupProbe+: { exec: exec } } },
      // ExecAction describes a "run in container" action.
      //
      // **Note:** This function merges passed data with existing values
      withExecMixin(exec): { backstage+: { startupProbe+: { exec+: exec } } },
      // Minimum consecutive failures for the probe to be considered failed after having succeeded. Defaults to 3. Minimum value is 1.
      withFailureThreshold(failureThreshold): { backstage+: { startupProbe+: { failureThreshold: failureThreshold } } },
      // GRPCAction specifies an action involving a GRPC service.
      withGrpc(grpc): { backstage+: { startupProbe+: { grpc: grpc } } },
      // GRPCAction specifies an action involving a GRPC service.
      //
      // **Note:** This function merges passed data with existing values
      withGrpcMixin(grpc): { backstage+: { startupProbe+: { grpc+: grpc } } },
      // HTTPGetAction describes an action based on HTTP Get requests.
      withHttpGet(httpGet): { backstage+: { startupProbe+: { httpGet: httpGet } } },
      // HTTPGetAction describes an action based on HTTP Get requests.
      //
      // **Note:** This function merges passed data with existing values
      withHttpGetMixin(httpGet): { backstage+: { startupProbe+: { httpGet+: httpGet } } },
      // Number of seconds after the container has started before liveness probes are initiated. More info: https://kubernetes.io/docs/concepts/workloads/pods/pod-lifecycle#container-probes
      withInitialDelaySeconds(initialDelaySeconds): { backstage+: { startupProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // How often (in seconds) to perform the probe. Default to 10 seconds. Minimum value is 1.
      withPeriodSeconds(periodSeconds): { backstage+: { startupProbe+: { periodSeconds: periodSeconds } } },
      // Minimum consecutive successes for the probe to be considered successful after having failed. Defaults to 1. Must be 1 for liveness and startup. Minimum value is 1.
      withSuccessThreshold(successThreshold): { backstage+: { startupProbe+: { successThreshold: successThreshold } } },
      // TCPSocketAction describes an action based on opening a socket
      withTcpSocket(tcpSocket): { backstage+: { startupProbe+: { tcpSocket: tcpSocket } } },
      // TCPSocketAction describes an action based on opening a socket
      //
      // **Note:** This function merges passed data with existing values
      withTcpSocketMixin(tcpSocket): { backstage+: { startupProbe+: { tcpSocket+: tcpSocket } } },
      // Optional duration in seconds the pod needs to terminate gracefully upon probe failure. The grace period is the duration in seconds after the processes running in the pod are sent a termination signal and the time when the processes are forcibly halted with a kill signal. Set this value longer than the expected cleanup time for your process. If this value is nil, the pod's terminationGracePeriodSeconds will be used. Otherwise, this value overrides the value provided by the pod spec. Value must be non-negative integer. The value zero indicates stop immediately via the kill signal (no opportunity to shut down). This is a beta field and requires enabling ProbeTerminationGracePeriod feature gate. Minimum value is 1. spec.terminationGracePeriodSeconds is used if unset.
      withTerminationGracePeriodSeconds(terminationGracePeriodSeconds): { backstage+: { startupProbe+: { terminationGracePeriodSeconds: terminationGracePeriodSeconds } } },
      // Number of seconds after which the probe times out. Defaults to 1 second. Minimum value is 1. More info: https://kubernetes.io/docs/concepts/workloads/pods/pod-lifecycle#container-probes
      withTimeoutSeconds(timeoutSeconds): { backstage+: { startupProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    // Helpers to construct a single item of `tolerations`.
    //
    // Node tolerations for server scheduling to nodes with taints: Ref: https://kubernetes.io/docs/concepts/scheduling-eviction/taint-and-toleration/
    tolerations: {
      // Effect indicates the taint effect to match. Empty means match all taint effects. When specified, allowed values are NoSchedule, PreferNoSchedule and NoExecute.
      withEffect(effect): { effect: effect },
      // Key is the taint key that the toleration applies to. Empty means match all taint keys. If the key is empty, operator must be Exists; this combination means to match all values and all keys.
      withKey(key): { key: key },
      // Operator represents a key's relationship to the value. Valid operators are Exists and Equal. Defaults to Equal. Exists is equivalent to wildcard for value, so that a pod can tolerate all taints of a particular category.
      withOperator(operator): { operator: operator },
      // TolerationSeconds represents the period of time the toleration (which must be of effect NoExecute, otherwise this field is ignored) tolerates the taint. By default, it is not set, which means tolerate the taint forever (do not evict). Zero and negative values will be treated as 0 (evict immediately) by the system.
      withTolerationSeconds(tolerationSeconds): { tolerationSeconds: tolerationSeconds },
      // Value is the taint value the toleration matches to. If the operator is Exists, the value should be empty, otherwise just a regular string.
      withValue(value): { value: value },
    },
    // Helpers to construct a single item of `topologySpreadConstraints`.
    //
    // Topology Spread Constraint for pod assignment: Ref: https://kubernetes.io/docs/concepts/scheduling-eviction/assign-pod-node/#pod-topology-spread-constraints
    topologySpreadConstraints: {
      // A label selector is a label query over a set of resources. The result of matchLabels and matchExpressions are ANDed. An empty label selector matches all objects. A null label selector matches no objects.
      labelSelector: {
        // Transforms each element using the function f.
        mapMatchExpressions(f): { labelSelector+: { matchExpressions: std.map(f, super.matchExpressions) } },
        // Helpers to construct a single item of `matchExpressions`.
        //
        // matchExpressions is a list of label selector requirements. The requirements are ANDed.
        matchExpressions: {
          // Transforms each element using the function f.
          mapValues(f): { values: std.map(f, super.values) },
          // key is the label key that the selector applies to.
          withKey(key): { key: key },
          // operator represents a key's relationship to a set of values. Valid operators are In, NotIn, Exists and DoesNotExist.
          withOperator(operator): { operator: operator },
          // values is an array of string values. If the operator is In or NotIn, the values array must be non-empty. If the operator is Exists or DoesNotExist, the values array must be empty. This array is replaced during a strategic merge patch.
          withValues(values): { values: if std.isArray(v=values) then values else [values] },
          // values is an array of string values. If the operator is In or NotIn, the values array must be non-empty. If the operator is Exists or DoesNotExist, the values array must be empty. This array is replaced during a strategic merge patch.
          //
          // **Note:** This function appends passed data to existing values
          withValuesMixin(values): { values+: if std.isArray(v=values) then values else [values] },
        },
        // matchExpressions is a list of label selector requirements. The requirements are ANDed.
        withMatchExpressions(matchExpressions): { labelSelector+: { matchExpressions: if std.isArray(v=matchExpressions) then matchExpressions else [matchExpressions] } },
        // matchExpressions is a list of label selector requirements. The requirements are ANDed.
        //
        // **Note:** This function appends passed data to existing values
        withMatchExpressionsMixin(matchExpressions): { labelSelector+: { matchExpressions+: if std.isArray(v=matchExpressions) then matchExpressions else [matchExpressions] } },
        // matchLabels is a map of {key,value} pairs. A single {key,value} in the matchLabels map is equivalent to an element of matchExpressions, whose key field is "key", the operator is "In", and the values array contains only "value". The requirements are ANDed.
        withMatchLabels(matchLabels): { labelSelector+: { matchLabels: matchLabels } },
        // matchLabels is a map of {key,value} pairs. A single {key,value} in the matchLabels map is equivalent to an element of matchExpressions, whose key field is "key", the operator is "In", and the values array contains only "value". The requirements are ANDed.
        //
        // **Note:** This function merges passed data with existing values
        withMatchLabelsMixin(matchLabels): { labelSelector+: { matchLabels+: matchLabels } },
      },
      // Transforms each element using the function f.
      mapMatchLabelKeys(f): { matchLabelKeys: std.map(f, super.matchLabelKeys) },
      // A label selector is a label query over a set of resources. The result of matchLabels and matchExpressions are ANDed. An empty label selector matches all objects. A null label selector matches no objects.
      withLabelSelector(labelSelector): { labelSelector: labelSelector },
      // A label selector is a label query over a set of resources. The result of matchLabels and matchExpressions are ANDed. An empty label selector matches all objects. A null label selector matches no objects.
      //
      // **Note:** This function merges passed data with existing values
      withLabelSelectorMixin(labelSelector): { labelSelector+: labelSelector },
      // MatchLabelKeys is a set of pod label keys to select the pods over which spreading will be calculated. The keys are used to lookup values from the incoming pod labels, those key-value labels are ANDed with labelSelector to select the group of existing pods over which spreading will be calculated for the incoming pod. The same key is forbidden to exist in both MatchLabelKeys and LabelSelector. MatchLabelKeys cannot be set when LabelSelector isn't set. Keys that don't exist in the incoming pod labels will be ignored. A null or empty list means only match against labelSelector.
      //
      // This is a beta field and requires the MatchLabelKeysInPodTopologySpread feature gate to be enabled (enabled by default).
      withMatchLabelKeys(matchLabelKeys): { matchLabelKeys: if std.isArray(v=matchLabelKeys) then matchLabelKeys else [matchLabelKeys] },
      // MatchLabelKeys is a set of pod label keys to select the pods over which spreading will be calculated. The keys are used to lookup values from the incoming pod labels, those key-value labels are ANDed with labelSelector to select the group of existing pods over which spreading will be calculated for the incoming pod. The same key is forbidden to exist in both MatchLabelKeys and LabelSelector. MatchLabelKeys cannot be set when LabelSelector isn't set. Keys that don't exist in the incoming pod labels will be ignored. A null or empty list means only match against labelSelector.
      //
      // This is a beta field and requires the MatchLabelKeysInPodTopologySpread feature gate to be enabled (enabled by default).
      //
      // **Note:** This function appends passed data to existing values
      withMatchLabelKeysMixin(matchLabelKeys): { matchLabelKeys+: if std.isArray(v=matchLabelKeys) then matchLabelKeys else [matchLabelKeys] },
      // MaxSkew describes the degree to which pods may be unevenly distributed. When `whenUnsatisfiable=DoNotSchedule`, it is the maximum permitted difference between the number of matching pods in the target topology and the global minimum. The global minimum is the minimum number of matching pods in an eligible domain or zero if the number of eligible domains is less than MinDomains. For example, in a 3-zone cluster, MaxSkew is set to 1, and pods with the same labelSelector spread as 2/2/1: In this case, the global minimum is 1. | zone1 | zone2 | zone3 | |  P P  |  P P  |   P   | - if MaxSkew is 1, incoming pod can only be scheduled to zone3 to become 2/2/2; scheduling it onto zone1(zone2) would make the ActualSkew(3-1) on zone1(zone2) violate MaxSkew(1). - if MaxSkew is 2, incoming pod can be scheduled onto any zone. When `whenUnsatisfiable=ScheduleAnyway`, it is used to give higher precedence to topologies that satisfy it. It's a required field. Default value is 1 and 0 is not allowed.
      withMaxSkew(maxSkew): { maxSkew: maxSkew },
      // MinDomains indicates a minimum number of eligible domains. When the number of eligible domains with matching topology keys is less than minDomains, Pod Topology Spread treats "global minimum" as 0, and then the calculation of Skew is performed. And when the number of eligible domains with matching topology keys equals or greater than minDomains, this value has no effect on scheduling. As a result, when the number of eligible domains is less than minDomains, scheduler won't schedule more than maxSkew Pods to those domains. If value is nil, the constraint behaves as if MinDomains is equal to 1. Valid values are integers greater than 0. When value is not nil, WhenUnsatisfiable must be DoNotSchedule.
      //
      // For example, in a 3-zone cluster, MaxSkew is set to 2, MinDomains is set to 5 and pods with the same labelSelector spread as 2/2/2: | zone1 | zone2 | zone3 | |  P P  |  P P  |  P P  | The number of domains is less than 5(MinDomains), so "global minimum" is treated as 0. In this situation, new pod with the same labelSelector cannot be scheduled, because computed skew will be 3(3 - 0) if new Pod is scheduled to any of the three zones, it will violate MaxSkew.
      withMinDomains(minDomains): { minDomains: minDomains },
      // NodeAffinityPolicy indicates how we will treat Pod's nodeAffinity/nodeSelector when calculating pod topology spread skew. Options are: - Honor: only nodes matching nodeAffinity/nodeSelector are included in the calculations. - Ignore: nodeAffinity/nodeSelector are ignored. All nodes are included in the calculations.
      //
      // If this value is nil, the behavior is equivalent to the Honor policy.
      withNodeAffinityPolicy(nodeAffinityPolicy): { nodeAffinityPolicy: nodeAffinityPolicy },
      // NodeTaintsPolicy indicates how we will treat node taints when calculating pod topology spread skew. Options are: - Honor: nodes without taints, along with tainted nodes for which the incoming pod has a toleration, are included. - Ignore: node taints are ignored. All nodes are included.
      //
      // If this value is nil, the behavior is equivalent to the Ignore policy.
      withNodeTaintsPolicy(nodeTaintsPolicy): { nodeTaintsPolicy: nodeTaintsPolicy },
      // TopologyKey is the key of node labels. Nodes that have a label with this key and identical values are considered to be in the same topology. We consider each <key, value> as a "bucket", and try to put balanced number of pods into each bucket. We define a domain as a particular instance of a topology. Also, we define an eligible domain as a domain whose nodes meet the requirements of nodeAffinityPolicy and nodeTaintsPolicy. e.g. If TopologyKey is "kubernetes.io/hostname", each Node is a domain of that topology. And, if TopologyKey is "topology.kubernetes.io/zone", each zone is a domain of that topology. It's a required field.
      withTopologyKey(topologyKey): { topologyKey: topologyKey },
      // WhenUnsatisfiable indicates how to deal with a pod if it doesn't satisfy the spread constraint. - DoNotSchedule (default) tells the scheduler not to schedule it. - ScheduleAnyway tells the scheduler to schedule the pod in any location,
      //   but giving higher precedence to topologies that would help reduce the
      //   skew.
      // A constraint is considered "Unsatisfiable" for an incoming pod if and only if every possible node assignment for that pod would violate "MaxSkew" on some topology. For example, in a 3-zone cluster, MaxSkew is set to 1, and pods with the same labelSelector spread as 3/1/1: | zone1 | zone2 | zone3 | | P P P |   P   |   P   | If WhenUnsatisfiable is set to DoNotSchedule, incoming pod can only be scheduled to zone2(zone3) to become 3/2/1(3/1/2) as ActualSkew(2-1) on zone2(zone3) satisfies MaxSkew(1). In other words, the cluster can still be imbalanced, but scheduler won't make it *more* imbalanced. It's a required field.
      withWhenUnsatisfiable(whenUnsatisfiable): { whenUnsatisfiable: whenUnsatisfiable },
    },
    // Affinity for pod assignment: Ref: https://kubernetes.io/docs/concepts/configuration/assign-pod-node/#affinity-and-anti-affinity
    //
    // Default: `{}`
    withAffinity(affinity): { backstage+: { affinity: affinity } },
    // Affinity for pod assignment: Ref: https://kubernetes.io/docs/concepts/configuration/assign-pod-node/#affinity-and-anti-affinity
    //
    // Default: `{}`
    //
    // **Note:** This function merges passed data with existing values
    withAffinityMixin(affinity): { backstage+: { affinity+: affinity } },
    // Additional custom annotations for the `Deployment` resource
    //
    // Default: `{}`
    withAnnotations(annotations): { backstage+: { annotations: annotations } },
    // Additional custom annotations for the `Deployment` resource
    //
    // Default: `{}`
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { backstage+: { annotations+: annotations } },
    // Generates ConfigMap and configures it in the Backstage pods
    //
    // Default: `{}`
    withAppConfig(appConfig): { backstage+: { appConfig: appConfig } },
    // Generates ConfigMap and configures it in the Backstage pods
    //
    // Default: `{}`
    //
    // **Note:** This function merges passed data with existing values
    withAppConfigMixin(appConfig): { backstage+: { appConfig+: appConfig } },
    // Backstage container command arguments
    //
    // Default: `[]`
    withArgs(args): { backstage+: { args: if std.isArray(v=args) then args else [args] } },
    // Backstage container command arguments
    //
    // Default: `[]`
    //
    // **Note:** This function appends passed data to existing values
    withArgsMixin(args): { backstage+: { args+: if std.isArray(v=args) then args else [args] } },
    // Autoscaling parameters
    withAutoscaling(autoscaling): { backstage+: { autoscaling: autoscaling } },
    // Autoscaling parameters
    //
    // **Note:** This function merges passed data with existing values
    withAutoscalingMixin(autoscaling): { backstage+: { autoscaling+: autoscaling } },
    // Backstage container command
    //
    // Default: `["node","packages/backend"]`
    withCommand(command): { backstage+: { command: if std.isArray(v=command) then command else [command] } },
    // Backstage container command
    //
    // Default: `["node","packages/backend"]`
    //
    // **Note:** This function appends passed data to existing values
    withCommandMixin(command): { backstage+: { command+: if std.isArray(v=command) then command else [command] } },
    // Container ports on the Deployment
    withContainerPorts(containerPorts): { backstage+: { containerPorts: containerPorts } },
    // Container ports on the Deployment
    //
    // **Note:** This function merges passed data with existing values
    withContainerPortsMixin(containerPorts): { backstage+: { containerPorts+: containerPorts } },
    // SecurityContext holds security configuration that will be applied to a container. Some fields are present in both SecurityContext and PodSecurityContext.  When both are set, the values in SecurityContext take precedence.
    withContainerSecurityContext(containerSecurityContext): { backstage+: { containerSecurityContext: containerSecurityContext } },
    // SecurityContext holds security configuration that will be applied to a container. Some fields are present in both SecurityContext and PodSecurityContext.  When both are set, the values in SecurityContext take precedence.
    //
    // **Note:** This function merges passed data with existing values
    withContainerSecurityContextMixin(containerSecurityContext): { backstage+: { containerSecurityContext+: containerSecurityContext } },
    // Extra app configuration files to inline into command arguments
    //
    // Default: `[]`
    withExtraAppConfig(extraAppConfig): { backstage+: { extraAppConfig: if std.isArray(v=extraAppConfig) then extraAppConfig else [extraAppConfig] } },
    // Extra app configuration files to inline into command arguments
    //
    // Default: `[]`
    //
    // **Note:** This function appends passed data to existing values
    withExtraAppConfigMixin(extraAppConfig): { backstage+: { extraAppConfig+: if std.isArray(v=extraAppConfig) then extraAppConfig else [extraAppConfig] } },
    // Deployment sidecars.
    //
    // Default: `[]`
    withExtraContainers(extraContainers): { backstage+: { extraContainers: if std.isArray(v=extraContainers) then extraContainers else [extraContainers] } },
    // Deployment sidecars.
    //
    // Default: `[]`
    //
    // **Note:** This function appends passed data to existing values
    withExtraContainersMixin(extraContainers): { backstage+: { extraContainers+: if std.isArray(v=extraContainers) then extraContainers else [extraContainers] } },
    // Backstage container environment variables
    //
    // Default: `[]`
    withExtraEnvVars(extraEnvVars): { backstage+: { extraEnvVars: if std.isArray(v=extraEnvVars) then extraEnvVars else [extraEnvVars] } },
    // Backstage container environment variables from existing ConfigMaps: Translates into array of `envFrom.[].configMapRef.name`
    //
    // Default: `[]`
    withExtraEnvVarsCM(extraEnvVarsCM): { backstage+: { extraEnvVarsCM: if std.isArray(v=extraEnvVarsCM) then extraEnvVarsCM else [extraEnvVarsCM] } },
    // Backstage container environment variables from existing ConfigMaps: Translates into array of `envFrom.[].configMapRef.name`
    //
    // Default: `[]`
    //
    // **Note:** This function appends passed data to existing values
    withExtraEnvVarsCMMixin(extraEnvVarsCM): { backstage+: { extraEnvVarsCM+: if std.isArray(v=extraEnvVarsCM) then extraEnvVarsCM else [extraEnvVarsCM] } },
    // Backstage container environment variables
    //
    // Default: `[]`
    //
    // **Note:** This function appends passed data to existing values
    withExtraEnvVarsMixin(extraEnvVars): { backstage+: { extraEnvVars+: if std.isArray(v=extraEnvVars) then extraEnvVars else [extraEnvVars] } },
    // Backstage container environment variables from existing Secrets: Translates into array of `envFrom.[].secretRef.name`
    //
    // Default: `[]`
    withExtraEnvVarsSecrets(extraEnvVarsSecrets): { backstage+: { extraEnvVarsSecrets: if std.isArray(v=extraEnvVarsSecrets) then extraEnvVarsSecrets else [extraEnvVarsSecrets] } },
    // Backstage container environment variables from existing Secrets: Translates into array of `envFrom.[].secretRef.name`
    //
    // Default: `[]`
    //
    // **Note:** This function appends passed data to existing values
    withExtraEnvVarsSecretsMixin(extraEnvVarsSecrets): { backstage+: { extraEnvVarsSecrets+: if std.isArray(v=extraEnvVarsSecrets) then extraEnvVarsSecrets else [extraEnvVarsSecrets] } },
    // Extra ports to expose in the Backstage container
    //
    // Default: `[]`
    withExtraPorts(extraPorts): { backstage+: { extraPorts: if std.isArray(v=extraPorts) then extraPorts else [extraPorts] } },
    // Extra ports to expose in the Backstage container
    //
    // Default: `[]`
    //
    // **Note:** This function appends passed data to existing values
    withExtraPortsMixin(extraPorts): { backstage+: { extraPorts+: if std.isArray(v=extraPorts) then extraPorts else [extraPorts] } },
    // Backstage container additional volume mounts
    //
    // Default: `[]`
    withExtraVolumeMounts(extraVolumeMounts): { backstage+: { extraVolumeMounts: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    // Backstage container additional volume mounts
    //
    // Default: `[]`
    //
    // **Note:** This function appends passed data to existing values
    withExtraVolumeMountsMixin(extraVolumeMounts): { backstage+: { extraVolumeMounts+: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    // Backstage container additional volumes
    //
    // Default: `[]`
    withExtraVolumes(extraVolumes): { backstage+: { extraVolumes: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    // Backstage container additional volumes
    //
    // Default: `[]`
    //
    // **Note:** This function appends passed data to existing values
    withExtraVolumesMixin(extraVolumes): { backstage+: { extraVolumes+: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    // Adding entries to a Pod's /etc/hosts file provides Pod-level override of hostname resolution when DNS and other options are not applicable: Ref: https://kubernetes.io/docs/tasks/network/customize-hosts-file-for-pods/#adding-additional-entries-with-hostaliases
    //
    // Default: `[]`
    withHostAliases(hostAliases): { backstage+: { hostAliases: if std.isArray(v=hostAliases) then hostAliases else [hostAliases] } },
    // Adding entries to a Pod's /etc/hosts file provides Pod-level override of hostname resolution when DNS and other options are not applicable: Ref: https://kubernetes.io/docs/tasks/network/customize-hosts-file-for-pods/#adding-additional-entries-with-hostaliases
    //
    // Default: `[]`
    //
    // **Note:** This function appends passed data to existing values
    withHostAliasesMixin(hostAliases): { backstage+: { hostAliases+: if std.isArray(v=hostAliases) then hostAliases else [hostAliases] } },
    // Image parameters
    withImage(image): { backstage+: { image: image } },
    // Image parameters
    //
    // **Note:** This function merges passed data with existing values
    withImageMixin(image): { backstage+: { image+: image } },
    // Backstage container init containers
    //
    // Default: `[]`
    withInitContainers(initContainers): { backstage+: { initContainers: if std.isArray(v=initContainers) then initContainers else [initContainers] } },
    // Backstage container init containers
    //
    // Default: `[]`
    //
    // **Note:** This function appends passed data to existing values
    withInitContainersMixin(initContainers): { backstage+: { initContainers+: if std.isArray(v=initContainers) then initContainers else [initContainers] } },
    // Directory containing the backstage installation
    //
    // Default: `"/app"`
    withInstallDir(installDir): { backstage+: { installDir: installDir } },
    // Lifecycle describes actions that the management system should take in response to container lifecycle events. For the PostStart and PreStop lifecycle handlers, management of the container blocks until the action is complete, unless the container process fails, in which case the handler is aborted.
    withLifecycleHooks(lifecycleHooks): { backstage+: { lifecycleHooks: lifecycleHooks } },
    // Lifecycle describes actions that the management system should take in response to container lifecycle events. For the PostStart and PreStop lifecycle handlers, management of the container blocks until the action is complete, unless the container process fails, in which case the handler is aborted.
    //
    // **Note:** This function merges passed data with existing values
    withLifecycleHooksMixin(lifecycleHooks): { backstage+: { lifecycleHooks+: lifecycleHooks } },
    // Probe describes a health check to be performed against a container to determine whether it is alive or ready to receive traffic.
    withLivenessProbe(livenessProbe): { backstage+: { livenessProbe: livenessProbe } },
    // Probe describes a health check to be performed against a container to determine whether it is alive or ready to receive traffic.
    //
    // **Note:** This function merges passed data with existing values
    withLivenessProbeMixin(livenessProbe): { backstage+: { livenessProbe+: livenessProbe } },
    // Node labels for pod assignment: Ref: https://kubernetes.io/docs/concepts/scheduling-eviction/assign-pod-node/#nodeselector
    //
    // Default: `{}`
    withNodeSelector(nodeSelector): { backstage+: { nodeSelector: nodeSelector } },
    // Node labels for pod assignment: Ref: https://kubernetes.io/docs/concepts/scheduling-eviction/assign-pod-node/#nodeselector
    //
    // Default: `{}`
    //
    // **Note:** This function merges passed data with existing values
    withNodeSelectorMixin(nodeSelector): { backstage+: { nodeSelector+: nodeSelector } },
    // PDB parameters
    withPdb(pdb): { backstage+: { pdb: pdb } },
    // PDB parameters
    //
    // **Note:** This function merges passed data with existing values
    withPdbMixin(pdb): { backstage+: { pdb+: pdb } },
    // Annotations to add to the backend deployment pods
    //
    // Default: `{}`
    withPodAnnotations(podAnnotations): { backstage+: { podAnnotations: podAnnotations } },
    // Annotations to add to the backend deployment pods
    //
    // Default: `{}`
    //
    // **Note:** This function merges passed data with existing values
    withPodAnnotationsMixin(podAnnotations): { backstage+: { podAnnotations+: podAnnotations } },
    // Labels to add to the backend deployment pods
    //
    // Default: `{}`
    withPodLabels(podLabels): { backstage+: { podLabels: podLabels } },
    // Labels to add to the backend deployment pods
    //
    // Default: `{}`
    //
    // **Note:** This function merges passed data with existing values
    withPodLabelsMixin(podLabels): { backstage+: { podLabels+: podLabels } },
    // SecurityContext holds security configuration that will be applied to a container. Some fields are present in both SecurityContext and PodSecurityContext.  When both are set, the values in SecurityContext take precedence.
    withPodSecurityContext(podSecurityContext): { backstage+: { podSecurityContext: podSecurityContext } },
    // SecurityContext holds security configuration that will be applied to a container. Some fields are present in both SecurityContext and PodSecurityContext.  When both are set, the values in SecurityContext take precedence.
    //
    // **Note:** This function merges passed data with existing values
    withPodSecurityContextMixin(podSecurityContext): { backstage+: { podSecurityContext+: podSecurityContext } },
    // Priority class name for pod scheduling: Ref: https://kubernetes.io/docs/concepts/scheduling-eviction/pod-priority-preemption/
    //
    // Default: `""`
    withPriorityClassName(priorityClassName): { backstage+: { priorityClassName: priorityClassName } },
    // Probe describes a health check to be performed against a container to determine whether it is alive or ready to receive traffic.
    withReadinessProbe(readinessProbe): { backstage+: { readinessProbe: readinessProbe } },
    // Probe describes a health check to be performed against a container to determine whether it is alive or ready to receive traffic.
    //
    // **Note:** This function merges passed data with existing values
    withReadinessProbeMixin(readinessProbe): { backstage+: { readinessProbe+: readinessProbe } },
    // Number of deployment replicas
    //
    // Default: `1`
    withReplicas(replicas): { backstage+: { replicas: replicas } },
    // ResourceRequirements describes the compute resource requirements.
    withResources(resources): { backstage+: { resources: resources } },
    // ResourceRequirements describes the compute resource requirements.
    //
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { backstage+: { resources+: resources } },
    // The count of deployment revisions
    //
    // Default: `10`
    withRevisionHistoryLimit(revisionHistoryLimit): { backstage+: { revisionHistoryLimit: revisionHistoryLimit } },
    // Probe describes a health check to be performed against a container to determine whether it is alive or ready to receive traffic.
    withStartupProbe(startupProbe): { backstage+: { startupProbe: startupProbe } },
    // Probe describes a health check to be performed against a container to determine whether it is alive or ready to receive traffic.
    //
    // **Note:** This function merges passed data with existing values
    withStartupProbeMixin(startupProbe): { backstage+: { startupProbe+: startupProbe } },
    // Deployment update strategy: Kubernetes Deployment strategy (RollingUpdate or Recreate). Leave empty to use the Kubernetes default (RollingUpdate with maxSurge 25% and maxUnavailable 25%).
    //
    // Default: `{}`
    withStrategy(strategy): { backstage+: { strategy: strategy } },
    // Deployment update strategy: Kubernetes Deployment strategy (RollingUpdate or Recreate). Leave empty to use the Kubernetes default (RollingUpdate with maxSurge 25% and maxUnavailable 25%).
    //
    // Default: `{}`
    //
    // **Note:** This function merges passed data with existing values
    withStrategyMixin(strategy): { backstage+: { strategy+: strategy } },
    // Duration in seconds the pod needs to terminate gracefully before being force killed: Ref: https://kubernetes.io/docs/concepts/workloads/pods/pod-lifecycle/#pod-termination
    //
    // Default: `null`
    withTerminationGracePeriodSeconds(terminationGracePeriodSeconds): { backstage+: { terminationGracePeriodSeconds: terminationGracePeriodSeconds } },
    // Node tolerations for server scheduling to nodes with taints: Ref: https://kubernetes.io/docs/concepts/scheduling-eviction/taint-and-toleration/
    //
    // Default: `[]`
    withTolerations(tolerations): { backstage+: { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // Node tolerations for server scheduling to nodes with taints: Ref: https://kubernetes.io/docs/concepts/scheduling-eviction/taint-and-toleration/
    //
    // Default: `[]`
    //
    // **Note:** This function appends passed data to existing values
    withTolerationsMixin(tolerations): { backstage+: { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // Topology Spread Constraint for pod assignment: Ref: https://kubernetes.io/docs/concepts/scheduling-eviction/assign-pod-node/#pod-topology-spread-constraints
    //
    // Default: `[]`
    withTopologySpreadConstraints(topologySpreadConstraints): { backstage+: { topologySpreadConstraints: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] } },
    // Topology Spread Constraint for pod assignment: Ref: https://kubernetes.io/docs/concepts/scheduling-eviction/assign-pod-node/#pod-topology-spread-constraints
    //
    // Default: `[]`
    //
    // **Note:** This function appends passed data to existing values
    withTopologySpreadConstraintsMixin(topologySpreadConstraints): { backstage+: { topologySpreadConstraints+: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] } },
  },
  // Values of the `common` subchart.
  common: {
    // Default: `"common-chart"`
    withExampleValue(exampleValue): { common+: { exampleValue: exampleValue } },
  },
  // Enable diagnostic mode in the Deployment
  diagnosticMode: {
    // Transforms each element using the function f.
    mapArgs(f): { diagnosticMode+: { args: std.map(f, super.args) } },
    // Transforms each element using the function f.
    mapCommand(f): { diagnosticMode+: { command: std.map(f, super.command) } },
    // Args to override all containers in the Deployment
    //
    // Default: `["infinity"]`
    withArgs(args): { diagnosticMode+: { args: if std.isArray(v=args) then args else [args] } },
    // Args to override all containers in the Deployment
    //
    // Default: `["infinity"]`
    //
    // **Note:** This function appends passed data to existing values
    withArgsMixin(args): { diagnosticMode+: { args+: if std.isArray(v=args) then args else [args] } },
    // Command to override all containers in the Deployment
    //
    // Default: `["sleep"]`
    withCommand(command): { diagnosticMode+: { command: if std.isArray(v=command) then command else [command] } },
    // Command to override all containers in the Deployment
    //
    // Default: `["sleep"]`
    //
    // **Note:** This function appends passed data to existing values
    withCommandMixin(command): { diagnosticMode+: { command+: if std.isArray(v=command) then command else [command] } },
    // Enable diagnostic mode: All probes will be disabled and the command will be overridden
    //
    // Default: `false`
    withEnabled(enabled): { diagnosticMode+: { enabled: enabled } },
  },
  // Global parameters.
  global: {
    // Transforms each element using the function f.
    mapImagePullSecrets(f): { global+: { imagePullSecrets: std.map(f, super.imagePullSecrets) } },
    // Global Docker registry secret names as an array
    //
    // Default: `[]`
    withImagePullSecrets(imagePullSecrets): { global+: { imagePullSecrets: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] } },
    // Global Docker registry secret names as an array
    //
    // Default: `[]`
    //
    // **Note:** This function appends passed data to existing values
    withImagePullSecretsMixin(imagePullSecrets): { global+: { imagePullSecrets+: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] } },
    // Global Docker image registry
    //
    // Default: `""`
    withImageRegistry(imageRegistry): { global+: { imageRegistry: imageRegistry } },
  },
  // HTTPRoute parameters
  httpRoute: {
    // Transforms each element using the function f.
    mapHostnames(f): { httpRoute+: { hostnames: std.map(f, super.hostnames) } },
    // Transforms each element using the function f.
    mapParentRefs(f): { httpRoute+: { parentRefs: std.map(f, super.parentRefs) } },
    // Transforms the element whose `name` matches using transformFunc.
    mapParentRefsByName(name, transformFunc): { httpRoute+: { parentRefs: [if c.name == name then transformFunc(c) else c for c in super.parentRefs] } },
    // Transforms each element using the function f.
    mapRules(f): { httpRoute+: { rules: std.map(f, super.rules) } },
    // Transforms the element whose `name` matches using transformFunc.
    mapRulesByName(name, transformFunc): { httpRoute+: { rules: [if c.name == name then transformFunc(c) else c for c in super.rules] } },
    // Helpers to construct a single item of `parentRefs`.
    //
    // List of Gateways this HTTPRoute is attached to
    parentRefs: {
      // Group is the group of the referent.
      withGroup(group): { group: group },
      // Kind is kind of the referent.
      withKind(kind): { kind: kind },
      // Name is the name of the referent.
      withName(name): { name: name },
      // Namespace is the namespace of the referent.
      withNamespace(namespace): { namespace: namespace },
      // Port is the network port this Route targets.
      withPort(port): { port: port },
      // SectionName is the name of a section within the target resource.
      withSectionName(sectionName): { sectionName: sectionName },
    },
    // Helpers to construct a single item of `rules`.
    //
    // List of rules and filters applied to the HTTPRoute
    rules: {
      // Helpers to construct a single item of `backendRefs`.
      backendRefs: {
        withGroup(group): { group: group },
        withKind(kind): { kind: kind },
        withName(name): { name: name },
        withNamespace(namespace): { namespace: namespace },
        withPort(port): { port: port },
        withWeight(weight): { weight: weight },
      },
      // Transforms each element using the function f.
      mapBackendRefs(f): { backendRefs: std.map(f, super.backendRefs) },
      // Transforms the element whose `name` matches using transformFunc.
      mapBackendRefsByName(name, transformFunc): { backendRefs: [if c.name == name then transformFunc(c) else c for c in super.backendRefs] },
      // Transforms each element using the function f.
      mapFilters(f): { filters: std.map(f, super.filters) },
      // Transforms each element using the function f.
      mapMatches(f): { matches: std.map(f, super.matches) },
      // Helpers to construct a single item of `matches`.
      matches: {
        // Helpers to construct a single item of `headers`.
        headers: {
          withName(name): { name: name },
          // Allowed values: `"Exact"`, `"RegularExpression"`
          withType(type): { type: type },
          withValue(value): { value: value },
        },
        // Transforms each element using the function f.
        mapHeaders(f): { headers: std.map(f, super.headers) },
        // Transforms the element whose `name` matches using transformFunc.
        mapHeadersByName(name, transformFunc): { headers: [if c.name == name then transformFunc(c) else c for c in super.headers] },
        // Transforms each element using the function f.
        mapQueryParams(f): { queryParams: std.map(f, super.queryParams) },
        // Transforms the element whose `name` matches using transformFunc.
        mapQueryParamsByName(name, transformFunc): { queryParams: [if c.name == name then transformFunc(c) else c for c in super.queryParams] },
        // Path specifies a HTTP request path matcher.
        path: {
          // HTTPPathMatchType specifies the semantics of how HTTP paths should be compared.
          //
          // Allowed values: `"Exact"`, `"PathPrefix"`, `"RegularExpression"`
          withType(type): { path+: { type: type } },
          // Value of the HTTP path to match against.
          withValue(value): { path+: { value: value } },
        },
        // Helpers to construct a single item of `queryParams`.
        queryParams: {
          withName(name): { name: name },
          // Allowed values: `"Exact"`, `"RegularExpression"`
          withType(type): { type: type },
          withValue(value): { value: value },
        },
        withHeaders(headers): { headers: if std.isArray(v=headers) then headers else [headers] },
        // **Note:** This function appends passed data to existing values
        withHeadersMixin(headers): { headers+: if std.isArray(v=headers) then headers else [headers] },
        // Allowed values: `"GET"`, `"HEAD"`, `"POST"`, `"PUT"`, `"DELETE"`, `"CONNECT"`, `"OPTIONS"`, `"TRACE"`, `"PATCH"`
        withMethod(method): { method: method },
        // Path specifies a HTTP request path matcher.
        withPath(path): { path: path },
        // Path specifies a HTTP request path matcher.
        //
        // **Note:** This function merges passed data with existing values
        withPathMixin(path): { path+: path },
        withQueryParams(queryParams): { queryParams: if std.isArray(v=queryParams) then queryParams else [queryParams] },
        // **Note:** This function appends passed data to existing values
        withQueryParamsMixin(queryParams): { queryParams+: if std.isArray(v=queryParams) then queryParams else [queryParams] },
      },
      // Timeouts defines the timeouts that can be configured for an HTTP request.
      timeouts: {
        // BackendRequest specifies a timeout for an individual request from the gateway to a backend.
        withBackendRequest(backendRequest): { timeouts+: { backendRequest: backendRequest } },
        // Request specifies the maximum duration for a gateway to respond to an HTTP request.
        withRequest(request): { timeouts+: { request: request } },
      },
      withBackendRefs(backendRefs): { backendRefs: if std.isArray(v=backendRefs) then backendRefs else [backendRefs] },
      // **Note:** This function appends passed data to existing values
      withBackendRefsMixin(backendRefs): { backendRefs+: if std.isArray(v=backendRefs) then backendRefs else [backendRefs] },
      withFilters(filters): { filters: if std.isArray(v=filters) then filters else [filters] },
      // **Note:** This function appends passed data to existing values
      withFiltersMixin(filters): { filters+: if std.isArray(v=filters) then filters else [filters] },
      withMatches(matches): { matches: if std.isArray(v=matches) then matches else [matches] },
      // **Note:** This function appends passed data to existing values
      withMatchesMixin(matches): { matches+: if std.isArray(v=matches) then matches else [matches] },
      // Name is the name of the rule.
      withName(name): { name: name },
      // Timeouts defines the timeouts that can be configured for an HTTP request.
      withTimeouts(timeouts): { timeouts: timeouts },
      // Timeouts defines the timeouts that can be configured for an HTTP request.
      //
      // **Note:** This function merges passed data with existing values
      withTimeoutsMixin(timeouts): { timeouts+: timeouts },
    },
    // Additional annotations for the HTTPRoute resource
    //
    // Default: `{}`
    withAnnotations(annotations): { httpRoute+: { annotations: annotations } },
    // Additional annotations for the HTTPRoute resource
    //
    // Default: `{}`
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { httpRoute+: { annotations+: annotations } },
    // Enable the creation of the HTTPRoute resource
    //
    // Default: `false`
    withEnabled(enabled): { httpRoute+: { enabled: enabled } },
    // List of hostnames matching HTTP header
    //
    // Default: `[]`
    withHostnames(hostnames): { httpRoute+: { hostnames: if std.isArray(v=hostnames) then hostnames else [hostnames] } },
    // List of hostnames matching HTTP header
    //
    // Default: `[]`
    //
    // **Note:** This function appends passed data to existing values
    withHostnamesMixin(hostnames): { httpRoute+: { hostnames+: if std.isArray(v=hostnames) then hostnames else [hostnames] } },
    // Additional labels for the HTTPRoute resource
    //
    // Default: `{}`
    withLabels(labels): { httpRoute+: { labels: labels } },
    // Additional labels for the HTTPRoute resource
    //
    // Default: `{}`
    //
    // **Note:** This function merges passed data with existing values
    withLabelsMixin(labels): { httpRoute+: { labels+: labels } },
    // List of Gateways this HTTPRoute is attached to
    //
    // Default: `[]`
    withParentRefs(parentRefs): { httpRoute+: { parentRefs: if std.isArray(v=parentRefs) then parentRefs else [parentRefs] } },
    // List of Gateways this HTTPRoute is attached to
    //
    // Default: `[]`
    //
    // **Note:** This function appends passed data to existing values
    withParentRefsMixin(parentRefs): { httpRoute+: { parentRefs+: if std.isArray(v=parentRefs) then parentRefs else [parentRefs] } },
    // List of rules and filters applied to the HTTPRoute
    //
    // Default: `[]`
    withRules(rules): { httpRoute+: { rules: if std.isArray(v=rules) then rules else [rules] } },
    // List of rules and filters applied to the HTTPRoute
    //
    // Default: `[]`
    //
    // **Note:** This function appends passed data to existing values
    withRulesMixin(rules): { httpRoute+: { rules+: if std.isArray(v=rules) then rules else [rules] } },
  },
  // Ingress parameters
  ingress: {
    // Helpers to construct a single item of `extraHosts`.
    //
    // List of additional hostnames to be covered with this ingress record
    extraHosts: {
      withName(name): { name: name },
      withPath(path): { path: path },
      withPathType(pathType): { pathType: pathType },
      withPort(port): { port: port },
    },
    // Helpers to construct a single item of `extraTls`.
    //
    // The TLS configuration for additional hostnames to be covered with this ingress record.
    extraTls: {
      // Transforms each element using the function f.
      mapHosts(f): { hosts: std.map(f, super.hosts) },
      // hosts is a list of hosts included in the TLS certificate. The values in this list must match the name/s used in the tlsSecret. Defaults to the wildcard host setting for the loadbalancer controller fulfilling this Ingress, if left unspecified.
      withHosts(hosts): { hosts: if std.isArray(v=hosts) then hosts else [hosts] },
      // hosts is a list of hosts included in the TLS certificate. The values in this list must match the name/s used in the tlsSecret. Defaults to the wildcard host setting for the loadbalancer controller fulfilling this Ingress, if left unspecified.
      //
      // **Note:** This function appends passed data to existing values
      withHostsMixin(hosts): { hosts+: if std.isArray(v=hosts) then hosts else [hosts] },
      // secretName is the name of the secret used to terminate TLS traffic on port 443. Field is left optional to allow TLS routing based on SNI hostname alone. If the SNI host in a listener conflicts with the "Host" header field used by an IngressRule, the SNI host is used for termination and value of the "Host" header is used for routing.
      withSecretName(secretName): { secretName: secretName },
    },
    // Transforms each element using the function f.
    mapExtraHosts(f): { ingress+: { extraHosts: std.map(f, super.extraHosts) } },
    // Transforms the element whose `name` matches using transformFunc.
    mapExtraHostsByName(name, transformFunc): { ingress+: { extraHosts: [if c.name == name then transformFunc(c) else c for c in super.extraHosts] } },
    // Transforms each element using the function f.
    mapExtraTls(f): { ingress+: { extraTls: std.map(f, super.extraTls) } },
    // Ingress TLS parameters
    tls: {
      // Enable TLS configuration: TLS for the host defined at `ingress.host` parameter
      //
      // Default: `false`
      withEnabled(enabled): { ingress+: { tls+: { enabled: enabled } } },
      // The name to which the TLS Secret will be called
      //
      // Default: `""`
      withSecretName(secretName): { ingress+: { tls+: { secretName: secretName } } },
    },
    // Additional annotations for the Ingress resource
    //
    // Default: `{}`
    withAnnotations(annotations): { ingress+: { annotations: annotations } },
    // Additional annotations for the Ingress resource
    //
    // Default: `{}`
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { ingress+: { annotations+: annotations } },
    // Name of the IngressClass cluster resource which defines which controller will implement the resource.
    //
    // Default: `""`
    withClassName(className): { ingress+: { className: className } },
    // Enable the creation of the ingress resource
    //
    // Default: `false`
    withEnabled(enabled): { ingress+: { enabled: enabled } },
    // List of additional hostnames to be covered with this ingress record
    //
    // Default: `[]`
    withExtraHosts(extraHosts): { ingress+: { extraHosts: if std.isArray(v=extraHosts) then extraHosts else [extraHosts] } },
    // List of additional hostnames to be covered with this ingress record
    //
    // Default: `[]`
    //
    // **Note:** This function appends passed data to existing values
    withExtraHostsMixin(extraHosts): { ingress+: { extraHosts+: if std.isArray(v=extraHosts) then extraHosts else [extraHosts] } },
    // The TLS configuration for additional hostnames to be covered with this ingress record.
    //
    // Default: `[]`
    withExtraTls(extraTls): { ingress+: { extraTls: if std.isArray(v=extraTls) then extraTls else [extraTls] } },
    // The TLS configuration for additional hostnames to be covered with this ingress record.
    //
    // Default: `[]`
    //
    // **Note:** This function appends passed data to existing values
    withExtraTlsMixin(extraTls): { ingress+: { extraTls+: if std.isArray(v=extraTls) then extraTls else [extraTls] } },
    // Hostname to be used to expose the route to access the backstage application.
    //
    // Default: `""`
    withHost(host): { ingress+: { host: host } },
    // Additional labels for the Ingress resource
    //
    // Default: `{}`
    withLabels(labels): { ingress+: { labels: labels } },
    // Additional labels for the Ingress resource
    //
    // Default: `{}`
    //
    // **Note:** This function merges passed data with existing values
    withLabelsMixin(labels): { ingress+: { labels+: labels } },
    // Path to be used to expose the full route to access the backstage application.
    //
    // Default: `"/"`
    withPath(path): { ingress+: { path: path } },
    // Ingress TLS parameters
    withTls(tls): { ingress+: { tls: tls } },
    // Ingress TLS parameters
    //
    // **Note:** This function merges passed data with existing values
    withTlsMixin(tls): { ingress+: { tls+: tls } },
  },
  // Transforms each element using the function f.
  mapExtraDeploy(f): { extraDeploy: std.map(f, super.extraDeploy) },
  // Metrics configuration: Allows configuring your backstage instance as a scrape target for Prometheus. Ref: https://github.com/prometheus/prometheus
  metrics: {
    // ServiceMonitor configuration: A custom resource that is consumed by Prometheus Operator. Ref: https://github.com/prometheus-operator/prometheus-operator
    serviceMonitor: {
      // ServiceMonitor annotations
      //
      // Default: `{}`
      withAnnotations(annotations): { metrics+: { serviceMonitor+: { annotations: annotations } } },
      // ServiceMonitor annotations
      //
      // Default: `{}`
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { metrics+: { serviceMonitor+: { annotations+: annotations } } },
      // If enabled, a ServiceMonitor resource for Prometheus Operator is created: Prometheus Operator must be installed in your cluster prior to enabling.
      //
      // Default: `false`
      withEnabled(enabled): { metrics+: { serviceMonitor+: { enabled: enabled } } },
      // ServiceMonitor scrape interval
      //
      // Default: `null`
      withInterval(interval): { metrics+: { serviceMonitor+: { interval: interval } } },
      // Additional ServiceMonitor labels
      //
      // Default: `{}`
      withLabels(labels): { metrics+: { serviceMonitor+: { labels: labels } } },
      // Additional ServiceMonitor labels
      //
      // Default: `{}`
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { metrics+: { serviceMonitor+: { labels+: labels } } },
      // ServiceMonitor endpoint path: ote that the /metrics endpoint is NOT present in a freshly scaffolded Backstage app. To setup, follow the Prometheus metrics tutorial. https://github.com/backstage/backstage/blob/master/contrib/docs/tutorials/prometheus-metrics.md
      //
      // Default: `"/metrics"`
      withPath(path): { metrics+: { serviceMonitor+: { path: path } } },
      // ServiceMonitor endpoint port: The port where the metrics are exposed. If using OpenTelemetry as [documented here](https://backstage.io/docs/tutorials/setup-opentelemetry/), then the port needs to be explicitly specified. OpenTelemetry's default port is 9464.
      //
      // Default: `"http-backend"`
      withPort(port): { metrics+: { serviceMonitor+: { port: port } } },
    },
    // ServiceMonitor configuration: A custom resource that is consumed by Prometheus Operator. Ref: https://github.com/prometheus-operator/prometheus-operator
    withServiceMonitor(serviceMonitor): { metrics+: { serviceMonitor: serviceMonitor } },
    // ServiceMonitor configuration: A custom resource that is consumed by Prometheus Operator. Ref: https://github.com/prometheus-operator/prometheus-operator
    //
    // **Note:** This function merges passed data with existing values
    withServiceMonitorMixin(serviceMonitor): { metrics+: { serviceMonitor+: serviceMonitor } },
  },
  // Network policies
  networkPolicy: {
    // Custom egress rules for the network policy
    egressRules: {
      // Helpers to construct a single item of `customRules`.
      customRules: {
        // Transforms each element using the function f.
        mapPorts(f): { ports: std.map(f, super.ports) },
        // Transforms each element using the function f.
        mapTo(f): { to: std.map(f, super.to) },
        // Helpers to construct a single item of `ports`.
        //
        // ports is a list of destination ports for outgoing traffic. Each item in this list is combined using a logical OR. If this field is empty or missing, this rule matches all ports (traffic not restricted by port). If this field is present and contains at least one item, then this rule allows traffic only if the traffic matches at least one port in the list.
        ports: {
          // endPort indicates that the range of ports from port to endPort if set, inclusive, should be allowed by the policy. This field cannot be defined if the port field is not defined or if the port field is defined as a named (string) port. The endPort must be equal or greater than port.
          withEndPort(endPort): { endPort: endPort },
          withPort(port): { port: port },
          // protocol represents the protocol (TCP, UDP, or SCTP) which traffic must match. If not specified, this field defaults to TCP.
          withProtocol(protocol): { protocol: protocol },
        },
        // Helpers to construct a single item of `to`.
        //
        // to is a list of destinations for outgoing traffic of pods selected for this rule. Items in this list are combined using a logical OR operation. If this field is empty or missing, this rule matches all destinations (traffic not restricted by destination). If this field is present and contains at least one item, this rule allows traffic only if the traffic matches at least one item in the to list.
        to: {
          // IPBlock describes a particular CIDR (Ex. "192.168.1.0/24","2001:db8::/64") that is allowed to the pods matched by a NetworkPolicySpec's podSelector. The except entry describes CIDRs that should not be included within this rule.
          ipBlock: {
            // Transforms each element using the function f.
            mapExcept(f): { ipBlock+: { except: std.map(f, super.except) } },
            // cidr is a string representing the IPBlock Valid examples are "192.168.1.0/24" or "2001:db8::/64"
            withCidr(cidr): { ipBlock+: { cidr: cidr } },
            // except is a slice of CIDRs that should not be included within an IPBlock Valid examples are "192.168.1.0/24" or "2001:db8::/64" Except values will be rejected if they are outside the cidr range
            withExcept(except): { ipBlock+: { except: if std.isArray(v=except) then except else [except] } },
            // except is a slice of CIDRs that should not be included within an IPBlock Valid examples are "192.168.1.0/24" or "2001:db8::/64" Except values will be rejected if they are outside the cidr range
            //
            // **Note:** This function appends passed data to existing values
            withExceptMixin(except): { ipBlock+: { except+: if std.isArray(v=except) then except else [except] } },
          },
          // A label selector is a label query over a set of resources. The result of matchLabels and matchExpressions are ANDed. An empty label selector matches all objects. A null label selector matches no objects.
          namespaceSelector: {
            // Transforms each element using the function f.
            mapMatchExpressions(f): { namespaceSelector+: { matchExpressions: std.map(f, super.matchExpressions) } },
            // Helpers to construct a single item of `matchExpressions`.
            //
            // matchExpressions is a list of label selector requirements. The requirements are ANDed.
            matchExpressions: {
              // Transforms each element using the function f.
              mapValues(f): { values: std.map(f, super.values) },
              // key is the label key that the selector applies to.
              withKey(key): { key: key },
              // operator represents a key's relationship to a set of values. Valid operators are In, NotIn, Exists and DoesNotExist.
              withOperator(operator): { operator: operator },
              // values is an array of string values. If the operator is In or NotIn, the values array must be non-empty. If the operator is Exists or DoesNotExist, the values array must be empty. This array is replaced during a strategic merge patch.
              withValues(values): { values: if std.isArray(v=values) then values else [values] },
              // values is an array of string values. If the operator is In or NotIn, the values array must be non-empty. If the operator is Exists or DoesNotExist, the values array must be empty. This array is replaced during a strategic merge patch.
              //
              // **Note:** This function appends passed data to existing values
              withValuesMixin(values): { values+: if std.isArray(v=values) then values else [values] },
            },
            // matchExpressions is a list of label selector requirements. The requirements are ANDed.
            withMatchExpressions(matchExpressions): { namespaceSelector+: { matchExpressions: if std.isArray(v=matchExpressions) then matchExpressions else [matchExpressions] } },
            // matchExpressions is a list of label selector requirements. The requirements are ANDed.
            //
            // **Note:** This function appends passed data to existing values
            withMatchExpressionsMixin(matchExpressions): { namespaceSelector+: { matchExpressions+: if std.isArray(v=matchExpressions) then matchExpressions else [matchExpressions] } },
            // matchLabels is a map of {key,value} pairs. A single {key,value} in the matchLabels map is equivalent to an element of matchExpressions, whose key field is "key", the operator is "In", and the values array contains only "value". The requirements are ANDed.
            withMatchLabels(matchLabels): { namespaceSelector+: { matchLabels: matchLabels } },
            // matchLabels is a map of {key,value} pairs. A single {key,value} in the matchLabels map is equivalent to an element of matchExpressions, whose key field is "key", the operator is "In", and the values array contains only "value". The requirements are ANDed.
            //
            // **Note:** This function merges passed data with existing values
            withMatchLabelsMixin(matchLabels): { namespaceSelector+: { matchLabels+: matchLabels } },
          },
          // A label selector is a label query over a set of resources. The result of matchLabels and matchExpressions are ANDed. An empty label selector matches all objects. A null label selector matches no objects.
          podSelector: {
            // Transforms each element using the function f.
            mapMatchExpressions(f): { podSelector+: { matchExpressions: std.map(f, super.matchExpressions) } },
            // Helpers to construct a single item of `matchExpressions`.
            //
            // matchExpressions is a list of label selector requirements. The requirements are ANDed.
            matchExpressions: {
              // Transforms each element using the function f.
              mapValues(f): { values: std.map(f, super.values) },
              // key is the label key that the selector applies to.
              withKey(key): { key: key },
              // operator represents a key's relationship to a set of values. Valid operators are In, NotIn, Exists and DoesNotExist.
              withOperator(operator): { operator: operator },
              // values is an array of string values. If the operator is In or NotIn, the values array must be non-empty. If the operator is Exists or DoesNotExist, the values array must be empty. This array is replaced during a strategic merge patch.
              withValues(values): { values: if std.isArray(v=values) then values else [values] },
              // values is an array of string values. If the operator is In or NotIn, the values array must be non-empty. If the operator is Exists or DoesNotExist, the values array must be empty. This array is replaced during a strategic merge patch.
              //
              // **Note:** This function appends passed data to existing values
              withValuesMixin(values): { values+: if std.isArray(v=values) then values else [values] },
            },
            // matchExpressions is a list of label selector requirements. The requirements are ANDed.
            withMatchExpressions(matchExpressions): { podSelector+: { matchExpressions: if std.isArray(v=matchExpressions) then matchExpressions else [matchExpressions] } },
            // matchExpressions is a list of label selector requirements. The requirements are ANDed.
            //
            // **Note:** This function appends passed data to existing values
            withMatchExpressionsMixin(matchExpressions): { podSelector+: { matchExpressions+: if std.isArray(v=matchExpressions) then matchExpressions else [matchExpressions] } },
            // matchLabels is a map of {key,value} pairs. A single {key,value} in the matchLabels map is equivalent to an element of matchExpressions, whose key field is "key", the operator is "In", and the values array contains only "value". The requirements are ANDed.
            withMatchLabels(matchLabels): { podSelector+: { matchLabels: matchLabels } },
            // matchLabels is a map of {key,value} pairs. A single {key,value} in the matchLabels map is equivalent to an element of matchExpressions, whose key field is "key", the operator is "In", and the values array contains only "value". The requirements are ANDed.
            //
            // **Note:** This function merges passed data with existing values
            withMatchLabelsMixin(matchLabels): { podSelector+: { matchLabels+: matchLabels } },
          },
          // IPBlock describes a particular CIDR (Ex. "192.168.1.0/24","2001:db8::/64") that is allowed to the pods matched by a NetworkPolicySpec's podSelector. The except entry describes CIDRs that should not be included within this rule.
          withIpBlock(ipBlock): { ipBlock: ipBlock },
          // IPBlock describes a particular CIDR (Ex. "192.168.1.0/24","2001:db8::/64") that is allowed to the pods matched by a NetworkPolicySpec's podSelector. The except entry describes CIDRs that should not be included within this rule.
          //
          // **Note:** This function merges passed data with existing values
          withIpBlockMixin(ipBlock): { ipBlock+: ipBlock },
          // A label selector is a label query over a set of resources. The result of matchLabels and matchExpressions are ANDed. An empty label selector matches all objects. A null label selector matches no objects.
          withNamespaceSelector(namespaceSelector): { namespaceSelector: namespaceSelector },
          // A label selector is a label query over a set of resources. The result of matchLabels and matchExpressions are ANDed. An empty label selector matches all objects. A null label selector matches no objects.
          //
          // **Note:** This function merges passed data with existing values
          withNamespaceSelectorMixin(namespaceSelector): { namespaceSelector+: namespaceSelector },
          // A label selector is a label query over a set of resources. The result of matchLabels and matchExpressions are ANDed. An empty label selector matches all objects. A null label selector matches no objects.
          withPodSelector(podSelector): { podSelector: podSelector },
          // A label selector is a label query over a set of resources. The result of matchLabels and matchExpressions are ANDed. An empty label selector matches all objects. A null label selector matches no objects.
          //
          // **Note:** This function merges passed data with existing values
          withPodSelectorMixin(podSelector): { podSelector+: podSelector },
        },
        // ports is a list of destination ports for outgoing traffic. Each item in this list is combined using a logical OR. If this field is empty or missing, this rule matches all ports (traffic not restricted by port). If this field is present and contains at least one item, then this rule allows traffic only if the traffic matches at least one port in the list.
        withPorts(ports): { ports: if std.isArray(v=ports) then ports else [ports] },
        // ports is a list of destination ports for outgoing traffic. Each item in this list is combined using a logical OR. If this field is empty or missing, this rule matches all ports (traffic not restricted by port). If this field is present and contains at least one item, then this rule allows traffic only if the traffic matches at least one port in the list.
        //
        // **Note:** This function appends passed data to existing values
        withPortsMixin(ports): { ports+: if std.isArray(v=ports) then ports else [ports] },
        // to is a list of destinations for outgoing traffic of pods selected for this rule. Items in this list are combined using a logical OR operation. If this field is empty or missing, this rule matches all destinations (traffic not restricted by destination). If this field is present and contains at least one item, this rule allows traffic only if the traffic matches at least one item in the to list.
        withTo(to): { to: if std.isArray(v=to) then to else [to] },
        // to is a list of destinations for outgoing traffic of pods selected for this rule. Items in this list are combined using a logical OR operation. If this field is empty or missing, this rule matches all destinations (traffic not restricted by destination). If this field is present and contains at least one item, this rule allows traffic only if the traffic matches at least one item in the to list.
        //
        // **Note:** This function appends passed data to existing values
        withToMixin(to): { to+: if std.isArray(v=to) then to else [to] },
      },
      // Transforms each element using the function f.
      mapCustomRules(f): { networkPolicy+: { egressRules+: { customRules: std.map(f, super.customRules) } } },
      withCustomRules(customRules): { networkPolicy+: { egressRules+: { customRules: if std.isArray(v=customRules) then customRules else [customRules] } } },
      // **Note:** This function appends passed data to existing values
      withCustomRulesMixin(customRules): { networkPolicy+: { egressRules+: { customRules+: if std.isArray(v=customRules) then customRules else [customRules] } } },
      // Deny external connections. Should not be enabled when working with an external database.
      //
      // Default: `false`
      withDenyConnectionsToExternal(denyConnectionsToExternal): { networkPolicy+: { egressRules+: { denyConnectionsToExternal: denyConnectionsToExternal } } },
    },
    // Custom egress rules for the network policy
    ingressRules: {
      // Helpers to construct a single item of `customRules`.
      customRules: {
        // Helpers to construct a single item of `from`.
        //
        // from is a list of sources which should be able to access the pods selected for this rule. Items in this list are combined using a logical OR operation. If this field is empty or missing, this rule matches all sources (traffic not restricted by source). If this field is present and contains at least one item, this rule allows traffic only if the traffic matches at least one item in the from list.
        from: {
          // IPBlock describes a particular CIDR (Ex. "192.168.1.0/24","2001:db8::/64") that is allowed to the pods matched by a NetworkPolicySpec's podSelector. The except entry describes CIDRs that should not be included within this rule.
          ipBlock: {
            // Transforms each element using the function f.
            mapExcept(f): { ipBlock+: { except: std.map(f, super.except) } },
            // cidr is a string representing the IPBlock Valid examples are "192.168.1.0/24" or "2001:db8::/64"
            withCidr(cidr): { ipBlock+: { cidr: cidr } },
            // except is a slice of CIDRs that should not be included within an IPBlock Valid examples are "192.168.1.0/24" or "2001:db8::/64" Except values will be rejected if they are outside the cidr range
            withExcept(except): { ipBlock+: { except: if std.isArray(v=except) then except else [except] } },
            // except is a slice of CIDRs that should not be included within an IPBlock Valid examples are "192.168.1.0/24" or "2001:db8::/64" Except values will be rejected if they are outside the cidr range
            //
            // **Note:** This function appends passed data to existing values
            withExceptMixin(except): { ipBlock+: { except+: if std.isArray(v=except) then except else [except] } },
          },
          // A label selector is a label query over a set of resources. The result of matchLabels and matchExpressions are ANDed. An empty label selector matches all objects. A null label selector matches no objects.
          namespaceSelector: {
            // Transforms each element using the function f.
            mapMatchExpressions(f): { namespaceSelector+: { matchExpressions: std.map(f, super.matchExpressions) } },
            // Helpers to construct a single item of `matchExpressions`.
            //
            // matchExpressions is a list of label selector requirements. The requirements are ANDed.
            matchExpressions: {
              // Transforms each element using the function f.
              mapValues(f): { values: std.map(f, super.values) },
              // key is the label key that the selector applies to.
              withKey(key): { key: key },
              // operator represents a key's relationship to a set of values. Valid operators are In, NotIn, Exists and DoesNotExist.
              withOperator(operator): { operator: operator },
              // values is an array of string values. If the operator is In or NotIn, the values array must be non-empty. If the operator is Exists or DoesNotExist, the values array must be empty. This array is replaced during a strategic merge patch.
              withValues(values): { values: if std.isArray(v=values) then values else [values] },
              // values is an array of string values. If the operator is In or NotIn, the values array must be non-empty. If the operator is Exists or DoesNotExist, the values array must be empty. This array is replaced during a strategic merge patch.
              //
              // **Note:** This function appends passed data to existing values
              withValuesMixin(values): { values+: if std.isArray(v=values) then values else [values] },
            },
            // matchExpressions is a list of label selector requirements. The requirements are ANDed.
            withMatchExpressions(matchExpressions): { namespaceSelector+: { matchExpressions: if std.isArray(v=matchExpressions) then matchExpressions else [matchExpressions] } },
            // matchExpressions is a list of label selector requirements. The requirements are ANDed.
            //
            // **Note:** This function appends passed data to existing values
            withMatchExpressionsMixin(matchExpressions): { namespaceSelector+: { matchExpressions+: if std.isArray(v=matchExpressions) then matchExpressions else [matchExpressions] } },
            // matchLabels is a map of {key,value} pairs. A single {key,value} in the matchLabels map is equivalent to an element of matchExpressions, whose key field is "key", the operator is "In", and the values array contains only "value". The requirements are ANDed.
            withMatchLabels(matchLabels): { namespaceSelector+: { matchLabels: matchLabels } },
            // matchLabels is a map of {key,value} pairs. A single {key,value} in the matchLabels map is equivalent to an element of matchExpressions, whose key field is "key", the operator is "In", and the values array contains only "value". The requirements are ANDed.
            //
            // **Note:** This function merges passed data with existing values
            withMatchLabelsMixin(matchLabels): { namespaceSelector+: { matchLabels+: matchLabels } },
          },
          // A label selector is a label query over a set of resources. The result of matchLabels and matchExpressions are ANDed. An empty label selector matches all objects. A null label selector matches no objects.
          podSelector: {
            // Transforms each element using the function f.
            mapMatchExpressions(f): { podSelector+: { matchExpressions: std.map(f, super.matchExpressions) } },
            // Helpers to construct a single item of `matchExpressions`.
            //
            // matchExpressions is a list of label selector requirements. The requirements are ANDed.
            matchExpressions: {
              // Transforms each element using the function f.
              mapValues(f): { values: std.map(f, super.values) },
              // key is the label key that the selector applies to.
              withKey(key): { key: key },
              // operator represents a key's relationship to a set of values. Valid operators are In, NotIn, Exists and DoesNotExist.
              withOperator(operator): { operator: operator },
              // values is an array of string values. If the operator is In or NotIn, the values array must be non-empty. If the operator is Exists or DoesNotExist, the values array must be empty. This array is replaced during a strategic merge patch.
              withValues(values): { values: if std.isArray(v=values) then values else [values] },
              // values is an array of string values. If the operator is In or NotIn, the values array must be non-empty. If the operator is Exists or DoesNotExist, the values array must be empty. This array is replaced during a strategic merge patch.
              //
              // **Note:** This function appends passed data to existing values
              withValuesMixin(values): { values+: if std.isArray(v=values) then values else [values] },
            },
            // matchExpressions is a list of label selector requirements. The requirements are ANDed.
            withMatchExpressions(matchExpressions): { podSelector+: { matchExpressions: if std.isArray(v=matchExpressions) then matchExpressions else [matchExpressions] } },
            // matchExpressions is a list of label selector requirements. The requirements are ANDed.
            //
            // **Note:** This function appends passed data to existing values
            withMatchExpressionsMixin(matchExpressions): { podSelector+: { matchExpressions+: if std.isArray(v=matchExpressions) then matchExpressions else [matchExpressions] } },
            // matchLabels is a map of {key,value} pairs. A single {key,value} in the matchLabels map is equivalent to an element of matchExpressions, whose key field is "key", the operator is "In", and the values array contains only "value". The requirements are ANDed.
            withMatchLabels(matchLabels): { podSelector+: { matchLabels: matchLabels } },
            // matchLabels is a map of {key,value} pairs. A single {key,value} in the matchLabels map is equivalent to an element of matchExpressions, whose key field is "key", the operator is "In", and the values array contains only "value". The requirements are ANDed.
            //
            // **Note:** This function merges passed data with existing values
            withMatchLabelsMixin(matchLabels): { podSelector+: { matchLabels+: matchLabels } },
          },
          // IPBlock describes a particular CIDR (Ex. "192.168.1.0/24","2001:db8::/64") that is allowed to the pods matched by a NetworkPolicySpec's podSelector. The except entry describes CIDRs that should not be included within this rule.
          withIpBlock(ipBlock): { ipBlock: ipBlock },
          // IPBlock describes a particular CIDR (Ex. "192.168.1.0/24","2001:db8::/64") that is allowed to the pods matched by a NetworkPolicySpec's podSelector. The except entry describes CIDRs that should not be included within this rule.
          //
          // **Note:** This function merges passed data with existing values
          withIpBlockMixin(ipBlock): { ipBlock+: ipBlock },
          // A label selector is a label query over a set of resources. The result of matchLabels and matchExpressions are ANDed. An empty label selector matches all objects. A null label selector matches no objects.
          withNamespaceSelector(namespaceSelector): { namespaceSelector: namespaceSelector },
          // A label selector is a label query over a set of resources. The result of matchLabels and matchExpressions are ANDed. An empty label selector matches all objects. A null label selector matches no objects.
          //
          // **Note:** This function merges passed data with existing values
          withNamespaceSelectorMixin(namespaceSelector): { namespaceSelector+: namespaceSelector },
          // A label selector is a label query over a set of resources. The result of matchLabels and matchExpressions are ANDed. An empty label selector matches all objects. A null label selector matches no objects.
          withPodSelector(podSelector): { podSelector: podSelector },
          // A label selector is a label query over a set of resources. The result of matchLabels and matchExpressions are ANDed. An empty label selector matches all objects. A null label selector matches no objects.
          //
          // **Note:** This function merges passed data with existing values
          withPodSelectorMixin(podSelector): { podSelector+: podSelector },
        },
        // Transforms each element using the function f.
        mapFrom(f): { from: std.map(f, super.from) },
        // Transforms each element using the function f.
        mapPorts(f): { ports: std.map(f, super.ports) },
        // Helpers to construct a single item of `ports`.
        //
        // ports is a list of ports which should be made accessible on the pods selected for this rule. Each item in this list is combined using a logical OR. If this field is empty or missing, this rule matches all ports (traffic not restricted by port). If this field is present and contains at least one item, then this rule allows traffic only if the traffic matches at least one port in the list.
        ports: {
          // endPort indicates that the range of ports from port to endPort if set, inclusive, should be allowed by the policy. This field cannot be defined if the port field is not defined or if the port field is defined as a named (string) port. The endPort must be equal or greater than port.
          withEndPort(endPort): { endPort: endPort },
          withPort(port): { port: port },
          // protocol represents the protocol (TCP, UDP, or SCTP) which traffic must match. If not specified, this field defaults to TCP.
          withProtocol(protocol): { protocol: protocol },
        },
        // from is a list of sources which should be able to access the pods selected for this rule. Items in this list are combined using a logical OR operation. If this field is empty or missing, this rule matches all sources (traffic not restricted by source). If this field is present and contains at least one item, this rule allows traffic only if the traffic matches at least one item in the from list.
        withFrom(from): { from: if std.isArray(v=from) then from else [from] },
        // from is a list of sources which should be able to access the pods selected for this rule. Items in this list are combined using a logical OR operation. If this field is empty or missing, this rule matches all sources (traffic not restricted by source). If this field is present and contains at least one item, this rule allows traffic only if the traffic matches at least one item in the from list.
        //
        // **Note:** This function appends passed data to existing values
        withFromMixin(from): { from+: if std.isArray(v=from) then from else [from] },
        // ports is a list of ports which should be made accessible on the pods selected for this rule. Each item in this list is combined using a logical OR. If this field is empty or missing, this rule matches all ports (traffic not restricted by port). If this field is present and contains at least one item, then this rule allows traffic only if the traffic matches at least one port in the list.
        withPorts(ports): { ports: if std.isArray(v=ports) then ports else [ports] },
        // ports is a list of ports which should be made accessible on the pods selected for this rule. Each item in this list is combined using a logical OR. If this field is empty or missing, this rule matches all ports (traffic not restricted by port). If this field is present and contains at least one item, then this rule allows traffic only if the traffic matches at least one port in the list.
        //
        // **Note:** This function appends passed data to existing values
        withPortsMixin(ports): { ports+: if std.isArray(v=ports) then ports else [ports] },
      },
      // Transforms each element using the function f.
      mapCustomRules(f): { networkPolicy+: { ingressRules+: { customRules: std.map(f, super.customRules) } } },
      // A label selector is a label query over a set of resources. The result of matchLabels and matchExpressions are ANDed. An empty label selector matches all objects. A null label selector matches no objects.
      namespaceSelector: {
        // Transforms each element using the function f.
        mapMatchExpressions(f): { networkPolicy+: { ingressRules+: { namespaceSelector+: { matchExpressions: std.map(f, super.matchExpressions) } } } },
        // Helpers to construct a single item of `matchExpressions`.
        //
        // matchExpressions is a list of label selector requirements. The requirements are ANDed.
        matchExpressions: {
          // Transforms each element using the function f.
          mapValues(f): { values: std.map(f, super.values) },
          // key is the label key that the selector applies to.
          withKey(key): { key: key },
          // operator represents a key's relationship to a set of values. Valid operators are In, NotIn, Exists and DoesNotExist.
          withOperator(operator): { operator: operator },
          // values is an array of string values. If the operator is In or NotIn, the values array must be non-empty. If the operator is Exists or DoesNotExist, the values array must be empty. This array is replaced during a strategic merge patch.
          withValues(values): { values: if std.isArray(v=values) then values else [values] },
          // values is an array of string values. If the operator is In or NotIn, the values array must be non-empty. If the operator is Exists or DoesNotExist, the values array must be empty. This array is replaced during a strategic merge patch.
          //
          // **Note:** This function appends passed data to existing values
          withValuesMixin(values): { values+: if std.isArray(v=values) then values else [values] },
        },
        // matchExpressions is a list of label selector requirements. The requirements are ANDed.
        withMatchExpressions(matchExpressions): { networkPolicy+: { ingressRules+: { namespaceSelector+: { matchExpressions: if std.isArray(v=matchExpressions) then matchExpressions else [matchExpressions] } } } },
        // matchExpressions is a list of label selector requirements. The requirements are ANDed.
        //
        // **Note:** This function appends passed data to existing values
        withMatchExpressionsMixin(matchExpressions): { networkPolicy+: { ingressRules+: { namespaceSelector+: { matchExpressions+: if std.isArray(v=matchExpressions) then matchExpressions else [matchExpressions] } } } },
        // matchLabels is a map of {key,value} pairs. A single {key,value} in the matchLabels map is equivalent to an element of matchExpressions, whose key field is "key", the operator is "In", and the values array contains only "value". The requirements are ANDed.
        withMatchLabels(matchLabels): { networkPolicy+: { ingressRules+: { namespaceSelector+: { matchLabels: matchLabels } } } },
        // matchLabels is a map of {key,value} pairs. A single {key,value} in the matchLabels map is equivalent to an element of matchExpressions, whose key field is "key", the operator is "In", and the values array contains only "value". The requirements are ANDed.
        //
        // **Note:** This function merges passed data with existing values
        withMatchLabelsMixin(matchLabels): { networkPolicy+: { ingressRules+: { namespaceSelector+: { matchLabels+: matchLabels } } } },
      },
      // A label selector is a label query over a set of resources. The result of matchLabels and matchExpressions are ANDed. An empty label selector matches all objects. A null label selector matches no objects.
      podSelector: {
        // Transforms each element using the function f.
        mapMatchExpressions(f): { networkPolicy+: { ingressRules+: { podSelector+: { matchExpressions: std.map(f, super.matchExpressions) } } } },
        // Helpers to construct a single item of `matchExpressions`.
        //
        // matchExpressions is a list of label selector requirements. The requirements are ANDed.
        matchExpressions: {
          // Transforms each element using the function f.
          mapValues(f): { values: std.map(f, super.values) },
          // key is the label key that the selector applies to.
          withKey(key): { key: key },
          // operator represents a key's relationship to a set of values. Valid operators are In, NotIn, Exists and DoesNotExist.
          withOperator(operator): { operator: operator },
          // values is an array of string values. If the operator is In or NotIn, the values array must be non-empty. If the operator is Exists or DoesNotExist, the values array must be empty. This array is replaced during a strategic merge patch.
          withValues(values): { values: if std.isArray(v=values) then values else [values] },
          // values is an array of string values. If the operator is In or NotIn, the values array must be non-empty. If the operator is Exists or DoesNotExist, the values array must be empty. This array is replaced during a strategic merge patch.
          //
          // **Note:** This function appends passed data to existing values
          withValuesMixin(values): { values+: if std.isArray(v=values) then values else [values] },
        },
        // matchExpressions is a list of label selector requirements. The requirements are ANDed.
        withMatchExpressions(matchExpressions): { networkPolicy+: { ingressRules+: { podSelector+: { matchExpressions: if std.isArray(v=matchExpressions) then matchExpressions else [matchExpressions] } } } },
        // matchExpressions is a list of label selector requirements. The requirements are ANDed.
        //
        // **Note:** This function appends passed data to existing values
        withMatchExpressionsMixin(matchExpressions): { networkPolicy+: { ingressRules+: { podSelector+: { matchExpressions+: if std.isArray(v=matchExpressions) then matchExpressions else [matchExpressions] } } } },
        // matchLabels is a map of {key,value} pairs. A single {key,value} in the matchLabels map is equivalent to an element of matchExpressions, whose key field is "key", the operator is "In", and the values array contains only "value". The requirements are ANDed.
        withMatchLabels(matchLabels): { networkPolicy+: { ingressRules+: { podSelector+: { matchLabels: matchLabels } } } },
        // matchLabels is a map of {key,value} pairs. A single {key,value} in the matchLabels map is equivalent to an element of matchExpressions, whose key field is "key", the operator is "In", and the values array contains only "value". The requirements are ANDed.
        //
        // **Note:** This function merges passed data with existing values
        withMatchLabelsMixin(matchLabels): { networkPolicy+: { ingressRules+: { podSelector+: { matchLabels+: matchLabels } } } },
      },
      withCustomRules(customRules): { networkPolicy+: { ingressRules+: { customRules: if std.isArray(v=customRules) then customRules else [customRules] } } },
      // **Note:** This function appends passed data to existing values
      withCustomRulesMixin(customRules): { networkPolicy+: { ingressRules+: { customRules+: if std.isArray(v=customRules) then customRules else [customRules] } } },
      // A label selector is a label query over a set of resources. The result of matchLabels and matchExpressions are ANDed. An empty label selector matches all objects. A null label selector matches no objects.
      withNamespaceSelector(namespaceSelector): { networkPolicy+: { ingressRules+: { namespaceSelector: namespaceSelector } } },
      // A label selector is a label query over a set of resources. The result of matchLabels and matchExpressions are ANDed. An empty label selector matches all objects. A null label selector matches no objects.
      //
      // **Note:** This function merges passed data with existing values
      withNamespaceSelectorMixin(namespaceSelector): { networkPolicy+: { ingressRules+: { namespaceSelector+: namespaceSelector } } },
      // A label selector is a label query over a set of resources. The result of matchLabels and matchExpressions are ANDed. An empty label selector matches all objects. A null label selector matches no objects.
      withPodSelector(podSelector): { networkPolicy+: { ingressRules+: { podSelector: podSelector } } },
      // A label selector is a label query over a set of resources. The result of matchLabels and matchExpressions are ANDed. An empty label selector matches all objects. A null label selector matches no objects.
      //
      // **Note:** This function merges passed data with existing values
      withPodSelectorMixin(podSelector): { networkPolicy+: { ingressRules+: { podSelector+: podSelector } } },
    },
    // Custom egress rules for the network policy
    withEgressRules(egressRules): { networkPolicy+: { egressRules: egressRules } },
    // Custom egress rules for the network policy
    //
    // **Note:** This function merges passed data with existing values
    withEgressRulesMixin(egressRules): { networkPolicy+: { egressRules+: egressRules } },
    // Specifies whether a NetworkPolicy should be created
    //
    // Default: `false`
    withEnabled(enabled): { networkPolicy+: { enabled: enabled } },
    // Custom egress rules for the network policy
    withIngressRules(ingressRules): { networkPolicy+: { ingressRules: ingressRules } },
    // Custom egress rules for the network policy
    //
    // **Note:** This function merges passed data with existing values
    withIngressRulesMixin(ingressRules): { networkPolicy+: { ingressRules+: ingressRules } },
  },
  postgresql: {
    // Authentication configuration
    auth: {
      // PostgreSQL custom database: Name of the custom database to be created during the 1st initialization of PostgreSQL
      withDatabase(database): { postgresql+: { auth+: { database: database } } },
      // Enable "postgres" admin user: Assign a password to the "postgres" admin user. Otherwise, remote access will be blocked for this user
      withEnablePostgresUser(enablePostgresUser): { postgresql+: { auth+: { enablePostgresUser: enablePostgresUser } } },
      // Password for the custom user to create: Defaults to a random 10-character alphanumeric string if not set
      withPassword(password): { postgresql+: { auth+: { password: password } } },
      // Password for the "postgres" admin user: Defaults to a random 10-character alphanumeric string if not set
      withPostgresPassword(postgresPassword): { postgresql+: { auth+: { postgresPassword: postgresPassword } } },
      // Password for PostgreSQL replication user: Defaults to a random 10-character alphanumeric string if not set
      withReplicationPassword(replicationPassword): { postgresql+: { auth+: { replicationPassword: replicationPassword } } },
      // PostgreSQL replication user: Name of user used to manage replication.
      withReplicationUsername(replicationUsername): { postgresql+: { auth+: { replicationUsername: replicationUsername } } },
      // PostgreSQL custom user: Name of the custom user to be created during the 1st initialization of PostgreSQL. This user only has permissions on the PostgreSQL custom database
      withUsername(username): { postgresql+: { auth+: { username: username } } },
    },
    metrics: {
      // Configure metrics exporter
      withEnabled(enabled): { postgresql+: { metrics+: { enabled: enabled } } },
    },
    persistence: {
      // Persistent Volume Size
      withSize(size): { postgresql+: { persistence+: { size: size } } },
    },
    // Primary database configuration
    primary: {
      // Number of PostgreSQL Primary replicas: Allowed values: `0` or `1`
      //
      // Allowed values: `0`, `1`
      withReplicaCount(replicaCount): { postgresql+: { primary+: { replicaCount: replicaCount } } },
    },
    // Replication Details
    replication: {
      // Enable Replication
      withEnabled(enabled): { postgresql+: { replication+: { enabled: enabled } } },
      // read Replicas
      withReadReplicas(readReplicas): { postgresql+: { replication+: { readReplicas: readReplicas } } },
    },
    // Required Resources: Configure resource requests
    resources: {
      requests: {
        // CPU Request
        withCpu(cpu): { postgresql+: { resources+: { requests+: { cpu: cpu } } } },
        // Memory Request
        withMemory(memory): { postgresql+: { resources+: { requests+: { memory: memory } } } },
      },
      withRequests(requests): { postgresql+: { resources+: { requests: requests } } },
      // **Note:** This function merges passed data with existing values
      withRequestsMixin(requests): { postgresql+: { resources+: { requests+: requests } } },
    },
    volumePermissions: {
      // Enable Init Containers: Change the owner of the persist volume mountpoint to RunAsUser:fsGroup
      withEnabled(enabled): { postgresql+: { volumePermissions+: { enabled: enabled } } },
    },
    // PostgreSQL architecture: Allowed values: `standalone` or `replication`
    withArchitecture(architecture): { postgresql+: { architecture: architecture } },
    // Authentication configuration
    withAuth(auth): { postgresql+: { auth: auth } },
    // Authentication configuration
    //
    // **Note:** This function merges passed data with existing values
    withAuthMixin(auth): { postgresql+: { auth+: auth } },
    withMetrics(metrics): { postgresql+: { metrics: metrics } },
    // **Note:** This function merges passed data with existing values
    withMetricsMixin(metrics): { postgresql+: { metrics+: metrics } },
    withPersistence(persistence): { postgresql+: { persistence: persistence } },
    // **Note:** This function merges passed data with existing values
    withPersistenceMixin(persistence): { postgresql+: { persistence+: persistence } },
    // Primary database configuration
    withPrimary(primary): { postgresql+: { primary: primary } },
    // Primary database configuration
    //
    // **Note:** This function merges passed data with existing values
    withPrimaryMixin(primary): { postgresql+: { primary+: primary } },
    // Replication Details
    withReplication(replication): { postgresql+: { replication: replication } },
    // Replication Details
    //
    // **Note:** This function merges passed data with existing values
    withReplicationMixin(replication): { postgresql+: { replication+: replication } },
    // Required Resources: Configure resource requests
    withResources(resources): { postgresql+: { resources: resources } },
    // Required Resources: Configure resource requests
    //
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { postgresql+: { resources+: resources } },
    withVolumePermissions(volumePermissions): { postgresql+: { volumePermissions: volumePermissions } },
    // **Note:** This function merges passed data with existing values
    withVolumePermissionsMixin(volumePermissions): { postgresql+: { volumePermissions+: volumePermissions } },
  },
  // Service parameters
  service: {
    // Transforms each element using the function f.
    mapExtraPorts(f): { service+: { extraPorts: std.map(f, super.extraPorts) } },
    // Transforms each element using the function f.
    mapIpFamilies(f): { service+: { ipFamilies: std.map(f, super.ipFamilies) } },
    // Transforms each element using the function f.
    mapLoadBalancerSourceRanges(f): { service+: { loadBalancerSourceRanges: std.map(f, super.loadBalancerSourceRanges) } },
    // Node port for the Backstage client connections
    nodePorts: {
      // Node port for backend
      //
      // Default: `""`
      withBackend(backend): { service+: { nodePorts+: { backend: backend } } },
    },
    // Backstage svc port for client connections
    ports: {
      // Backstage svc port number
      //
      // Default: `7007`
      withBackend(backend): { service+: { ports+: { backend: backend } } },
      // Backstage svc port name
      //
      // Default: `"http-backend"`
      withName(name): { service+: { ports+: { name: name } } },
      // Backstage svc target port referencing receiving pod container port
      //
      // Default: `"backend"`
      withTargetPort(targetPort): { service+: { ports+: { targetPort: targetPort } } },
    },
    // Additional custom annotations for Backstage service
    //
    // Default: `{}`
    withAnnotations(annotations): { service+: { annotations: annotations } },
    // Additional custom annotations for Backstage service
    //
    // Default: `{}`
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { service+: { annotations+: annotations } },
    // Backstage service Cluster IP
    //
    // Default: `""`
    withClusterIP(clusterIP): { service+: { clusterIP: clusterIP } },
    // Backstage service external traffic policy: Ref: https://kubernetes.io/docs/tasks/access-application-cluster/create-external-load-balancer/#preserving-the-client-source-ip
    //
    // Allowed values: `"Cluster"`, `"Local"`
    //
    // Default: `"Cluster"`
    withExternalTrafficPolicy(externalTrafficPolicy): { service+: { externalTrafficPolicy: externalTrafficPolicy } },
    // Extra ports to expose in the Backstage service
    //
    // Default: `[]`
    withExtraPorts(extraPorts): { service+: { extraPorts: if std.isArray(v=extraPorts) then extraPorts else [extraPorts] } },
    // Extra ports to expose in the Backstage service
    //
    // Default: `[]`
    //
    // **Note:** This function appends passed data to existing values
    withExtraPortsMixin(extraPorts): { service+: { extraPorts+: if std.isArray(v=extraPorts) then extraPorts else [extraPorts] } },
    // Backstage service IP families: Ref: https://kubernetes.io/docs/concepts/services-networking/dual-stack/#services
    //
    // Default: `[]`
    withIpFamilies(ipFamilies): { service+: { ipFamilies: if std.isArray(v=ipFamilies) then ipFamilies else [ipFamilies] } },
    // Backstage service IP families: Ref: https://kubernetes.io/docs/concepts/services-networking/dual-stack/#services
    //
    // Default: `[]`
    //
    // **Note:** This function appends passed data to existing values
    withIpFamiliesMixin(ipFamilies): { service+: { ipFamilies+: if std.isArray(v=ipFamilies) then ipFamilies else [ipFamilies] } },
    // Backstage service IP family policy: Ref: https://kubernetes.io/docs/concepts/services-networking/dual-stack/#services
    //
    // Allowed values: `""`, `"SingleStack"`, `"PreferDualStack"`, `"RequireDualStack"`
    //
    // Default: `""`
    withIpFamilyPolicy(ipFamilyPolicy): { service+: { ipFamilyPolicy: ipFamilyPolicy } },
    // Backstage service Load Balancer IP: Ref: https://kubernetes.io/docs/concepts/services-networking/service/#loadbalancer
    //
    // Default: `""`
    withLoadBalancerIP(loadBalancerIP): { service+: { loadBalancerIP: loadBalancerIP } },
    // Load Balancer sources: Ref: https://kubernetes.io/docs/concepts/services-networking/service/#loadbalancer
    //
    // Default: `[]`
    withLoadBalancerSourceRanges(loadBalancerSourceRanges): { service+: { loadBalancerSourceRanges: if std.isArray(v=loadBalancerSourceRanges) then loadBalancerSourceRanges else [loadBalancerSourceRanges] } },
    // Load Balancer sources: Ref: https://kubernetes.io/docs/concepts/services-networking/service/#loadbalancer
    //
    // Default: `[]`
    //
    // **Note:** This function appends passed data to existing values
    withLoadBalancerSourceRangesMixin(loadBalancerSourceRanges): { service+: { loadBalancerSourceRanges+: if std.isArray(v=loadBalancerSourceRanges) then loadBalancerSourceRanges else [loadBalancerSourceRanges] } },
    // Node port for the Backstage client connections
    withNodePorts(nodePorts): { service+: { nodePorts: nodePorts } },
    // Node port for the Backstage client connections
    //
    // **Note:** This function merges passed data with existing values
    withNodePortsMixin(nodePorts): { service+: { nodePorts+: nodePorts } },
    // Backstage svc port for client connections
    withPorts(ports): { service+: { ports: ports } },
    // Backstage svc port for client connections
    //
    // **Note:** This function merges passed data with existing values
    withPortsMixin(ports): { service+: { ports+: ports } },
    // Control where client requests go, to the same pod or round-robin: Ref: https://kubernetes.io/docs/concepts/services-networking/service/#session-stickiness
    //
    // Allowed values: `"None"`, `"ClientIP"`
    //
    // Default: `"None"`
    withSessionAffinity(sessionAffinity): { service+: { sessionAffinity: sessionAffinity } },
    // Kubernetes Service type
    //
    // Allowed values: `"ClusterIP"`, `"NodePort"`, `"LoadBalancer"`, `"ExternalName"`
    //
    // Default: `"ClusterIP"`
    withType(type): { service+: { type: type } },
  },
  // Service Account Configuration
  serviceAccount: {
    // Additional custom annotations for the ServiceAccount.
    //
    // Default: `{}`
    withAnnotations(annotations): { serviceAccount+: { annotations: annotations } },
    // Additional custom annotations for the ServiceAccount.
    //
    // Default: `{}`
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { serviceAccount+: { annotations+: annotations } },
    // Auto-mount the service account token in the pod
    //
    // Default: `true`
    withAutomountServiceAccountToken(automountServiceAccountToken): { serviceAccount+: { automountServiceAccountToken: automountServiceAccountToken } },
    // Enable the creation of a ServiceAccount for Backstage pods
    //
    // Default: `false`
    withCreate(create): { serviceAccount+: { create: create } },
    // Additional custom labels to the service ServiceAccount.
    //
    // Default: `{}`
    withLabels(labels): { serviceAccount+: { labels: labels } },
    // Additional custom labels to the service ServiceAccount.
    //
    // Default: `{}`
    //
    // **Note:** This function merges passed data with existing values
    withLabelsMixin(labels): { serviceAccount+: { labels+: labels } },
    // Name of the ServiceAccount to use: If not set and `serviceAccount.create` is true, a name is generated
    //
    // Default: `""`
    withName(name): { serviceAccount+: { name: name } },
  },
  // Backstage parameters
  withBackstage(backstage): { backstage: backstage },
  // Backstage parameters
  //
  // **Note:** This function merges passed data with existing values
  withBackstageMixin(backstage): { backstage+: backstage },
  // Default Kubernetes cluster domain
  //
  // Default: `"cluster.local"`
  withClusterDomain(clusterDomain): { clusterDomain: clusterDomain },
  // Values of the `common` subchart.
  withCommon(common): { common: common },
  // Annotations to add to all deployed objects
  //
  // Default: `{}`
  withCommonAnnotations(commonAnnotations): { commonAnnotations: commonAnnotations },
  // Annotations to add to all deployed objects
  //
  // Default: `{}`
  //
  // **Note:** This function merges passed data with existing values
  withCommonAnnotationsMixin(commonAnnotations): { commonAnnotations+: commonAnnotations },
  // Labels to add to all deployed objects
  //
  // Default: `{}`
  withCommonLabels(commonLabels): { commonLabels: commonLabels },
  // Labels to add to all deployed objects
  //
  // Default: `{}`
  //
  // **Note:** This function merges passed data with existing values
  withCommonLabelsMixin(commonLabels): { commonLabels+: commonLabels },
  // Values of the `common` subchart.
  //
  // **Note:** This function merges passed data with existing values
  withCommonMixin(common): { common+: common },
  // Enable diagnostic mode in the Deployment
  withDiagnosticMode(diagnosticMode): { diagnosticMode: diagnosticMode },
  // Enable diagnostic mode in the Deployment
  //
  // **Note:** This function merges passed data with existing values
  withDiagnosticModeMixin(diagnosticMode): { diagnosticMode+: diagnosticMode },
  // Array of extra objects to deploy with the release
  //
  // Default: `[]`
  withExtraDeploy(extraDeploy): { extraDeploy: if std.isArray(v=extraDeploy) then extraDeploy else [extraDeploy] },
  // Array of extra objects to deploy with the release
  //
  // Default: `[]`
  //
  // **Note:** This function appends passed data to existing values
  withExtraDeployMixin(extraDeploy): { extraDeploy+: if std.isArray(v=extraDeploy) then extraDeploy else [extraDeploy] },
  // String to fully override common.names.fullname
  //
  // Default: `""`
  withFullnameOverride(fullnameOverride): { fullnameOverride: fullnameOverride },
  // Global parameters.
  withGlobal(global): { global: global },
  // Global parameters.
  //
  // **Note:** This function merges passed data with existing values
  withGlobalMixin(global): { global+: global },
  // HTTPRoute parameters
  withHttpRoute(httpRoute): { httpRoute: httpRoute },
  // HTTPRoute parameters
  //
  // **Note:** This function merges passed data with existing values
  withHttpRouteMixin(httpRoute): { httpRoute+: httpRoute },
  // Ingress parameters
  withIngress(ingress): { ingress: ingress },
  // Ingress parameters
  //
  // **Note:** This function merges passed data with existing values
  withIngressMixin(ingress): { ingress+: ingress },
  // Override Kubernetes version
  //
  // Default: `""`
  withKubeVersion(kubeVersion): { kubeVersion: kubeVersion },
  // Metrics configuration: Allows configuring your backstage instance as a scrape target for Prometheus. Ref: https://github.com/prometheus/prometheus
  withMetrics(metrics): { metrics: metrics },
  // Metrics configuration: Allows configuring your backstage instance as a scrape target for Prometheus. Ref: https://github.com/prometheus/prometheus
  //
  // **Note:** This function merges passed data with existing values
  withMetricsMixin(metrics): { metrics+: metrics },
  // String to partially override common.names.fullname
  //
  // Default: `""`
  withNameOverride(nameOverride): { nameOverride: nameOverride },
  // Network policies
  withNetworkPolicy(networkPolicy): { networkPolicy: networkPolicy },
  // Network policies
  //
  // **Note:** This function merges passed data with existing values
  withNetworkPolicyMixin(networkPolicy): { networkPolicy+: networkPolicy },
  withPostgresql(postgresql): { postgresql: postgresql },
  // **Note:** This function merges passed data with existing values
  withPostgresqlMixin(postgresql): { postgresql+: postgresql },
  // Service parameters
  withService(service): { service: service },
  // Service Account Configuration
  withServiceAccount(serviceAccount): { serviceAccount: serviceAccount },
  // Service Account Configuration
  //
  // **Note:** This function merges passed data with existing values
  withServiceAccountMixin(serviceAccount): { serviceAccount+: serviceAccount },
  // Service parameters
  //
  // **Note:** This function merges passed data with existing values
  withServiceMixin(service): { service+: service },
}
