class DashboardQueries {
  factory DashboardQueries() {
    return instance;
  }
  const DashboardQueries._();

  static const DashboardQueries instance = DashboardQueries._();

  /// Fetch all products to get total count
  Map<String, dynamic> numberOfProducts() {
    return {
      'query': '''
        {
          products {
            id
            title
          }
        }
      '''
    };
  }

  /// Fetch all categories to get total count
  Map<String, dynamic> numberOfCategories() {
    return {
      'query': '''
        {
          categories {
            id
            name
          }
        }
      '''
    };
  }

  /// Fetch all users to get total count
  Map<String, dynamic> numberOfUsers() {
    return {
      'query': '''
        {
          users {
            id
            name
            email
          }
        }
      '''
    };
  }
}
