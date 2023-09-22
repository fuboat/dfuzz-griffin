#include "trimmer.hh"
#include "../adaptor/adaptor.hh"

#if !(defined(SQUIRREL_MYSQL) || defined(SQUIRREL_SQLITE) || \
      defined(SQUIRREL_POSTGRES))
#define SQUIRREL_SQLITE
#endif

#ifdef SQUIRREL_MYSQL
#include "../mysql/include/mutator.h"
#include "../mysql/parser/bison_parser.h"
#include "../mysql/parser/flex_lexer.h"
using SqlStmt = Program;
#endif

#ifdef SQUIRREL_POSTGRES
#include "../postgres/include/mutator.h"
#include "../postgres/parser/bison_parser.h"
#include "../postgres/parser/flex_lexer.h"
using SqlStmt = Program;
#endif

#ifdef SQUIRREL_SQLITE
#include "../sqlite/include/mutator.h"
#include "../sqlite/parser/bison_parser.h"
#include "../sqlite/parser/flex_lexer.h"
using SqlStmt = Program;
#endif

#include <assert.h>
#include <memory>

using namespace std;

namespace SquirrelTrimmer {

static std::string to_string(IR * ir) {
    if (ir == NULL) {
        return "";
    } else {
        return ir->to_string();
    }
}

Trimmer::Trimmer(std::string const& case_to_trim, Mutator* mutator)
    : original_ir(NULL),
      m_current_pos(NULL),
      m_current_trim_opt(SUBTREE),
      m_current_replacement_old(NULL),
      m_current_replacement_new(NULL),
      mutator(mutator) {
    prepare_the_min_size_IR_with_type();
    init(case_to_trim);
}

Trimmer::~Trimmer() {
    if (cur_root() != NULL) {
        deep_delete(cur_root());
    }
}

void Trimmer::init(std::string const & case_to_trim) {

    if (original_ir != NULL) {
        deep_delete(cur_root());
        original_ir = NULL;
    }

    original_case = case_to_trim;
    original_ir = SquirrelAdaptor::sql2IR(original_case);

    assert(original_ir != NULL);

    std::cerr << "[ORIGINAL]: " << original_ir->to_string() << std::endl;

    m_current_pos = original_ir;
    m_current_trim_opt = REPLACE;
    m_ancestors.clear();

    generate_trimmed_case();
}

void Trimmer::trim_succeed() {
    if (m_current_trim_opt == SUBTREE) {
        m_current_trim_opt = RIGHT_UP;

        auto new_m_current_pos = deep_copy(m_current_pos);

        deep_delete(cur_root());
        m_ancestors.clear();

        m_current_pos = new_m_current_pos;

    } else if (m_current_trim_opt == REPLACE) {
        m_current_trim_opt = RIGHT_UP;
        deep_delete(m_current_pos);
        m_current_pos = deep_copy(m_current_replacement_new);
        replace_child_of_cur_pa(m_current_replacement_new, m_current_pos);
    } else if (m_current_trim_opt == LEFT_UP) {
        if (m_current_pos->left_ != NULL) {
            m_current_trim_opt = RIGHT_UP;
            auto new_m_current_pos = deep_copy(m_current_pos->left_);
            replace_child_of_cur_pa(m_current_pos->left_, new_m_current_pos);
            deep_delete(m_current_pos);
            m_current_pos = new_m_current_pos;
        }
    } else if (m_current_trim_opt == RIGHT_UP) {
        if (m_current_pos->right_ != NULL) {
            m_current_trim_opt = RIGHT_UP;
            auto new_m_current_pos = deep_copy(m_current_pos->right_);
            replace_child_of_cur_pa(m_current_pos->right_, new_m_current_pos);
            deep_delete(m_current_pos);
            m_current_pos = new_m_current_pos;
        }
    } else {
        assert(false);
    }

    next_state();
}

void Trimmer::trim_fail() {
    if (m_current_trim_opt == SUBTREE) {

    } else if (m_current_trim_opt == REPLACE) {
        replace_child_of_cur_pa(m_current_replacement_new, m_current_pos);
    } else if (m_current_trim_opt == LEFT_UP) {
        if (m_current_pos->left_ != NULL) {
            replace_child_of_cur_pa(m_current_pos->left_, m_current_pos);
        }
    } else if (m_current_trim_opt == RIGHT_UP) {
        if (m_current_pos->right_ != NULL) {
            replace_child_of_cur_pa(m_current_pos->right_, m_current_pos);
        }
    } else {
        assert(false);
    }

    next_state();
}

bool Trimmer::is_trim_done() {
    return m_current_pos == NULL;
}

std::string Trimmer::get_cur_trim_case() {
    return trimmed_case;
}

void Trimmer::generate_trimmed_case() {

    if (m_current_pos == NULL) {
        trimmed_case = "";
    } else if (m_current_trim_opt == SUBTREE) {
        trimmed_case = m_current_pos->to_string();
    } else if (m_current_trim_opt == REPLACE) {
        auto ir_type = m_current_pos->type_;
        auto min_ir = min_IR[ir_type];

        static auto empty_ir = std::make_unique<IR>(kStringLiteral, "");

        m_current_replacement_old = m_current_pos;
        m_current_replacement_new = min_ir;

        if (min_ir == NULL) {
            m_current_replacement_new = empty_ir.get();
        }

        if (!m_ancestors.empty()) {
            replace_child_of_cur_pa(m_current_replacement_old,
                                    m_current_replacement_new);
            trimmed_case = m_ancestors.front()->to_string();
        } else {
            trimmed_case = to_string(m_current_replacement_new);
        }
    } else if (m_current_trim_opt == LEFT_UP) {

        if (m_current_pos->left_ != NULL) {
            replace_child_of_cur_pa(m_current_pos, m_current_pos->left_);
        }

        trimmed_case = cur_root() ? to_string(cur_root())
                                  : to_string(m_current_pos->left_);

    } else if (m_current_trim_opt == RIGHT_UP) {
        if (m_current_pos->right_ != NULL) {
            replace_child_of_cur_pa(m_current_pos, m_current_pos->right_);
        }

        trimmed_case = cur_root() ? to_string(cur_root())
                                  : to_string(m_current_pos->right_);
    } else {
        assert(false);
    }
}

static int size_of_IR_tree(IR* ir) {
    if (ir == NULL) {
        return 0;
    }

    return 1 + size_of_IR_tree(ir->left_) + size_of_IR_tree(ir->right_);
}

bool Trimmer::is_valuable_node_current() {
    
    IR*& cur = m_current_pos;

    if (cur == NULL) {
        return true;
    }

    if (cur->op_ == NULL ||
        (cur->op_->prefix_ == "" && cur->op_->middle_ == "" &&
         cur->op_->suffix_ == "")) {
        return false;
    } else {
        return true;
    }
}

void Trimmer::work_to_next_node() {
    IR*& cur = m_current_pos;

    if (cur->left_ != NULL) {
        m_ancestors.push_back(cur);
        cur = cur->left_;
        // std::cerr << "*** MOVE TO LEFT***" << std::endl;
    } else if (cur->right_ != NULL) {
        m_ancestors.push_back(cur);
        cur = cur->right_;
        // std::cerr << "*** MOVE TO RIGHT***" << std::endl;
    } else {
        while (cur_pa() != NULL) {
            if (cur_pa()->left_ == cur && cur_pa()->right_ != NULL) {
                if (cur_pa()->right_ == cur) {
                    std::cerr << cur_pa() << std::endl;
                    std::cerr << cur_pa()->left_ << std::endl;
                    std::cerr << cur_pa()->right_ << std::endl;
                }

                assert(cur_pa()->right_ != cur);
                cur = cur_pa()->right_;
                break;
            } else if (cur_pa()->right_ == cur || cur_pa()->right_ == NULL) {
                cur = cur_pa();
                m_ancestors.pop_back();
            } else {
                std::cerr << cur_pa() << std::endl;
                std::cerr << cur_pa()->left_ << std::endl;
                std::cerr << cur_pa()->right_ << std::endl;
                std::cerr << cur << std::endl;
                assert(false);
            }

            // std::cerr << "*** MOVE TO FAR NEXT ...***" << std::endl;
        }

        if (cur_pa() == NULL) {
            deep_delete(m_current_pos);
            m_current_pos = NULL;

            // std::cerr << "*** IN THE END..." << std::endl;
        }
    }
}

void Trimmer::next_state() {

    // TODO

    if (m_current_trim_opt == EMPTY) {
        m_current_trim_opt = SUBTREE;
    } else if (m_current_trim_opt == SUBTREE) {
        m_current_trim_opt = REPLACE;
    } else if (m_current_trim_opt == REPLACE) {
        m_current_trim_opt = LEFT_UP;
    } else if (m_current_trim_opt == LEFT_UP) {
        m_current_trim_opt = RIGHT_UP;
    } else {
        // if (m_current_trim_opt == RIGHT_UP)
        m_current_trim_opt = SUBTREE;

        while (true) {
            work_to_next_node();
            if (is_valuable_node_current()) {
                break;
            }
        }
    }

    generate_trimmed_case();
}

void Trimmer::replace_child_of_cur_pa(IR * origin, IR * target) {

    assert(origin != NULL && target != NULL);

    if (cur_pa() != NULL) {
        if (cur_pa()->left_ == origin) {
            cur_pa()->left_ = target;
        }
        if (cur_pa()->right_ == origin) {
            cur_pa()->right_ = target;
        }
    }
}

IR * Trimmer::cur_root() {
    if (m_ancestors.empty()) {
        return m_current_pos;
    } else {
        return m_ancestors.front();
    }
}

IR * Trimmer::cur_pa() {
    if (m_ancestors.empty()) {
        return NULL;
    } else {
        return m_ancestors.back();
    }
}

void Trimmer::prepare_the_min_size_IR_with_type() {

    if (mutator == NULL) {
        return ;
    }

#if defined(SQUIRREL_SQLITE)
    for (auto & ir_type_irs_p : mutator->ir_libary_2D_) {
#elif defined(SQUIRREL_MYSQL) || defined(SQUIRREL_POSTGRES)
    for (auto & ir_type_irs_p : mutator->ir_library_) {
#endif
        auto ir_type = ir_type_irs_p.first;
        auto & irs = ir_type_irs_p.second;

        int min_size = INT32_MAX;
        IR * min_ir = NULL;

        for (auto ir : irs) {
            auto size = size_of_IR_tree(ir);

            if (size < min_size) {
                min_size = size;
                min_ir = ir;
            }
        }

        min_IR[ir_type] = min_ir;
    }
}
}  // namespace SquirrelTrimmer