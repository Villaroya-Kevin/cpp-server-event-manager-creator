from conans import ConanFile, CMake
import os

class EventManagerCreator(ConanFile):
    name = "event-manager-creator"
    version = "1.0.6"
    settings = "os", "compiler", "build_type", "arch"
    generators = "cmake", "txt"
    exports_sources = "CMakeLists.txt", "src/*", "include/*"
    options = {
        "coverage": [False, True],
        "test": [False, True]
    }
    default_options = {
        "coverage": False,
        "test": False
    }

    def build_requirements(self):
        self.build_requires("cmake-common-options/[^1.0.0, loose=False]")
        self.build_requires("boost-ext-ut/[^1.1.9, loose=False]@obspher/third")

    def imports(self):
        self.copy("*.cmake")
        self.copy("cpp-server", src="bin", dst="bin")

    def requirements(self):
        self.requires("event-manager-models/[^1.0.6, loose=False]")
        self.requires("api-core/[^1.0.0, loose=False]")
        self.requires("mysql-obspher/[^0.0.1, loose=False]")
        self.requires("database-sql/[^1.0.0, loose=False]")
        self.requires("mongodb-obspher/[^0.0.1, loose=False]")
        self.requires("mutex-manager-module/[^1.0.0, loose=False]")

    def build(self):
        cmake = CMake(self)
        if self.options.coverage:
            cmake.definitions["CONAN_C_FLAGS"] += " -fprofile-arcs -ftest-coverage"
            cmake.definitions["CONAN_CXX_FLAGS"] += " -fprofile-arcs -ftest-coverage"
        cmake.configure()
        cmake.build()
        
        if self.options.test:
            mysql_host = os.getenv("MYSQL_HOST", "localhost")
            mysql_port = int(os.getenv("MYSQL_PORT", 3306))
            mongo_host = os.getenv("MONGO_HOST", "localhost")
            mongo_port = int(os.getenv("MONGO_PORT", 27017))

            test_command = f"./bin/unit_test {mysql_host} {mysql_port} {mongo_host} {mongo_port}"
            self.run(test_command)
            if self.options.coverage:
                self.run(f'gcovr -r {self.source_folder}')

    def package(self):
        self.copy("*.a", dst="lib", src="lib")
        self.copy("*.hpp", dst="include", src="include")

    def package_info(self):
        self.cpp_info.libs = [self.name] 
        if self.settings.os == "Linux":
            self.cpp_info.exelinkflags.append("-lresolv")
