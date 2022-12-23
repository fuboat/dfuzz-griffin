WITH 
jennifer_0 AS (select  
    subq_0.c2 as c0, 
    subq_0.c0 as c1, 
    subq_0.c2 as c2, 
    subq_0.c6 as c3, 
    subq_0.c6 as c4, 
    subq_0.c3 as c5, 
    subq_0.c4 as c6, 
    subq_0.c1 as c7, 
    subq_0.c1 as c8, 
    (select student_id from students)
       as c9, 
    (select student_id2 from students)
       as c10, 
    subq_0.c6 as c11, 
    84 as c12, 
    subq_0.c0 as c13, 
    88 as c14
  from 
    (select  
          ref_0.student_id as c0, 
          case when EXISTS (
              select  
                  ref_1.student_id as c0, 
                  ref_1.student_id as c1
                from 
                  students as ref_1
                where EXISTS (
                  select  
                      ref_2.student_id as c0, 
                      ref_2.student_id as c1, 
                      ref_1.student_id2 as c2
                    from 
                      students as ref_2
                    where cast(null as DOUBLE) LIKE
-- 173909543
 ref_2.student_id)) then ref_0.student_id else ref_0.student_id end
             as c1, 
          (select student_id2 from students)
             as c2, 
          ref_0.student_id2 as c3, 
          ref_0.student_id2 as c4, 
          ref_0.student_id as c5, 
          ref_0.student_id2 as c6
        from 
          students as ref_0
        where ref_0.student_id <=
-- 561009460
 ref_0.student_id) as subq_0
  where EXISTS (
    select  
        subq_0.c1 as c0, 
        subq_0.c5 as c1, 
        ref_3.student_id as c2, 
        38 as c3
      from 
        students as ref_3
      where subq_0.c5 =
-- 1369043554
 subq_0.c1)), 

jennifer_1 AS (select  
    subq_1.c1 as c0, 
    subq_1.c8 as c1, 
    subq_1.c0 as c2
  from 
    (select  
          ref_4.student_id2 as c0, 
          ref_4.student_id2 as c1, 
          ref_4.student_id as c2, 
          ref_4.student_id as c3, 
          ref_4.student_id2 as c4, 
          ref_4.student_id2 as c5, 
          ref_4.student_id2 as c6, 
          ref_4.student_id as c7, 
          ref_4.student_id2 as c8, 
          ref_4.student_id as c9, 
          ref_4.student_id as c10, 
          ref_4.student_id2 as c11, 
          ref_4.student_id2 as c12
        from 
          students as ref_4
        where ref_4.student_id2 is not NULL) as subq_1
  where subq_1.c10 <=
-- 561009460
 subq_1.c9)
select  
    subq_2.c0 as c0, 
    94 as c1, 
    case when case when (subq_2.c0 LIKE
-- 1769392729
 subq_2.c0) 
            or (subq_2.c0 LIKE
-- 2130512841
 cast(null as DOUBLE)) then (select student_id from students)
             else (select student_id from students)
             end
           LIKE
-- 161493215
 subq_2.c0 then subq_2.c0 else subq_2.c0 end
       as c2, 
    case when ((1=1)) 
        and (EXP
-- 916914554
(
            cast((select student_id from students)
               as DOUBLE)) >=
-- 512845455
 (select student_id from students)
            ) then INSTR
-- 1731333016
(
        cast(subq_2.c0 as TEXT),
        cast(subq_2.c0 as TEXT)) else INSTR
-- 1731333016
(
        cast(subq_2.c0 as TEXT),
        cast(subq_2.c0 as TEXT)) end
       as c3
  from 
    (select  
          ref_6.c4 as c0
        from 
          jennifer_1 as ref_5
              inner join jennifer_0 as ref_6
              on ((select student_id from students)
                     <
-- 1034543698
 ref_6.c1)
            inner join jennifer_0 as ref_7
              right join jennifer_0 as ref_8
              on (ref_7.c1 = ref_8.c1 )
            on (ref_8.c8 LIKE
-- 161493215
 ref_8.c3)
        where (((((1<>1)) 
                or ((ref_6.c13 <=
-- 561009460
 ref_7.c7) 
                  or (ref_6.c1 LIKE
-- 161493215
 ref_8.c6))) 
              and (ref_6.c1 !=
-- 2002059187
 ref_8.c7)) 
            or (ref_7.c1 LIKE
-- 161493215
 ref_8.c3)) 
          or (((1<>1)) 
            and ((1<>1)))) as subq_2
  where CEIL
-- 433742216
(
      cast(cast(null as DOUBLE) as DOUBLE)) LIKE
-- 173909543
 cast(null as DOUBLE)
