import copy
import json
import random

import sqlglot

from abc import ABC, abstractmethod

from sqlglot import Expression, exp


class TrimmerInterface(ABC):
    @abstractmethod
    def is_trim_done(self) -> bool:
        """Check if the trim operation is done."""
        pass

    @abstractmethod
    def get_cur_trim_case(self) -> str:
        """Get the current trim case."""
        pass

    @abstractmethod
    def init(self, case_to_trim) -> None:
        """Initialize with the case to be trimmed."""
        pass

    @abstractmethod
    def trim_succeed(self) -> None:
        """Indicate that the current trim case has succeeded."""
        pass

    @abstractmethod
    def trim_fail(self) -> None:
        """Indicate that the current trim case has failed."""
        pass


class SqlglotTrimmer(TrimmerInterface):

    def __init__(self, testcase: str, dialect_name: str):

        self.dialect: str = dialect_name
        self.testcase: str = testcase
        self.ast: sqlglot.Expression = sqlglot.parse_one(testcase)
        self.cur_node: sqlglot.Expression = self.ast
        self.top_target_node: sqlglot.Expression = self.ast

    def next_state(self) -> None:

        if self.cur_node is None:
            return

        if self.top_target_node != self.ast:
            self.top_target_node = self.top_target_node.parent
            return

        last_visited_node = None

        idx = 0

        for node, parent, key in self.ast.walk(bfs=False):
            idx += 1

            if last_visited_node is self.cur_node:
                self.cur_node = node
                self.top_target_node = self.cur_node.parent
                return

            last_visited_node = node

        self.cur_node = None
        self.top_target_node = None

    def is_trim_done(self) -> bool:
        return self.cur_node is None

    @staticmethod
    def construct_trimmed_ast(original_ast: Expression, old_node: Expression, new_node: Expression) -> Expression:
        old_node.args["is_the_fate"] = True
        copied = original_ast.transform(lambda node: new_node.copy() if node.args.get("is_the_fate") else node)
        old_node.args.pop("is_the_fate")
        return copied

    def get_cur_trim_case(self) -> str:
        if self.cur_node is None:
            return self.ast.sql(dialect=self.dialect)

        trimmed_ast = self.construct_trimmed_ast(self.ast, self.top_target_node, self.cur_node)
        return trimmed_ast.sql(dialect=self.dialect)

    def init(self, case_to_trim) -> None:
        self.testcase = case_to_trim
        self.ast = sqlglot.parse_one(case_to_trim)
        self.cur_node = self.ast
        self.top_target_node = self.ast

    def trim_succeed(self) -> None:
        root_is_replaced = self.top_target_node is self.ast

        self.top_target_node.replace(self.cur_node)
        self.top_target_node = self.cur_node

        if root_is_replaced:
            self.ast = self.cur_node
            self.cur_node = self.cur_node
            self.top_target_node = self.cur_node

        self.next_state()

    def trim_fail(self) -> None:
        self.next_state()


trimmer = None


class _ProjectionCanonicalizer:
    """
    Normalize only the identifiers that are expected to drift when the
    single-select converter regenerates CTEs and aliases.

    Function names, type names, literals, operators, and keywords are left
    untouched on purpose. The trimmer wants to treat those as semantic signal,
    not as cosmetic naming noise.
    """

    def __init__(self) -> None:
        self.relation_names: dict[str, str] = {}
        self.column_names: dict[str, str] = {}

    @staticmethod
    def _to_identifier(name: str) -> exp.Identifier:
        return exp.to_identifier(name)

    @staticmethod
    def _normalized_name(name: str | None, mapping: dict[str, str], prefix: str) -> str | None:
        if not name:
            return None
        if name not in mapping:
            mapping[name] = f"{prefix}{len(mapping)}"
        return mapping[name]

    def _normalize_relation(self, name: str | None) -> str | None:
        return self._normalized_name(name, self.relation_names, "rel")

    def _normalize_column(self, name: str | None) -> str | None:
        return self._normalized_name(name, self.column_names, "col")

    def canonicalize(self, sql: str, dialect_name: str) -> str:
        tree = sqlglot.parse_one(sql, read=dialect_name)

        for node in tree.walk(bfs=False):
            if isinstance(node, exp.TableAlias):
                new_name = self._normalize_relation(node.name)
                if new_name is not None:
                    node.set("this", self._to_identifier(new_name))
                continue

            if isinstance(node, exp.Table):
                if isinstance(node.this, exp.Identifier):
                    new_name = self._normalize_relation(node.name)
                    if new_name is not None:
                        node.set("this", self._to_identifier(new_name))
                continue

            if isinstance(node, exp.Column):
                if isinstance(node.args.get("table"), exp.Identifier):
                    new_table = self._normalize_relation(node.table)
                    if new_table is not None:
                        node.set("table", self._to_identifier(new_table))

                if isinstance(node.this, exp.Identifier):
                    new_name = self._normalize_column(node.name)
                    if new_name is not None:
                        node.set("this", self._to_identifier(new_name))
                continue

            if isinstance(node, exp.Alias):
                alias = node.args.get("alias")
                if isinstance(alias, exp.Identifier):
                    new_name = self._normalize_column(alias.name)
                    if new_name is not None:
                        node.set("alias", self._to_identifier(new_name))

        return tree.sql(dialect=dialect_name)


def init(case_str_to_trim: str, dialect_name: str) -> None:
    global trimmer
    trimmer = SqlglotTrimmer(case_str_to_trim, dialect_name)
    return


def is_trim_done() -> bool:
    return trimmer.is_trim_done()


def get_cur_trim_case() -> str:
    return trimmer.get_cur_trim_case()


def trim_succeed() -> None:
    trimmer.trim_succeed()


def trim_fail() -> None:
    trimmer.trim_fail()


def canonicalize_cases(case_list: list[str], dialect_name: str) -> str:
    normalized = []
    for case in case_list:
        canonicalizer = _ProjectionCanonicalizer()
        normalized.append(canonicalizer.canonicalize(case, dialect_name))
    return json.dumps(normalized, ensure_ascii=False, separators=(",", ":"))


if __name__ == "__main__":

    testcase = "SELECT (WITH x(x) AS (SELECT 1) SELECT 1 FROM x WHERE (SELECT * FROM ((SELECT 1 FROM x) ORDER BY x) AS x));"

    trimmer = SqlglotTrimmer(testcase, "mysql")

    while not trimmer.is_trim_done():
        print(trimmer.get_cur_trim_case())
        if random.randint(1, 30) == 1:
            trimmer.trim_succeed()
        else:
            trimmer.trim_fail()

    print(trimmer.get_cur_trim_case())
