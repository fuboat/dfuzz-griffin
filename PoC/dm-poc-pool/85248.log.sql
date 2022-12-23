WITH 
jennifer_0 AS (select  
    subq_1.c0 as c0, 
    subq_1.c1 as c1, 
    subq_1.c2 as c2, 
    subq_1.c0 as c3
  from 
    (select  
          subq_0.c4 as c0, 
          case when EXISTS (
              select  
                  25 as c0, 
                  ref_1.student_id as c1, 
                  ref_1.student_id2 as c2
                from 
                  students as ref_1
                where EXISTS (
                  select  
                      ref_1.student_id as c0
                    from 
                      students as ref_2
                    where (select student_id from students)
                         LIKE
-- 1648609
 subq_0.c2)) then subq_0.c1 else subq_0.c1 end
             as c1, 
          100 as c2
        from 
          (select  
                ref_0.student_id as c0, 
                ref_0.student_id as c1, 
                ref_0.student_id as c2, 
                (select student_id2 from students)
                   as c3, 
                ref_0.student_id as c4
              from 
                students as ref_0
              where (ref_0.student_id2 LIKE
-- 1932874974
 ref_0.student_id) 
                or (ref_0.student_id >=
-- 701807124
 ref_0.student_id)) as subq_0
        where subq_0.c0 =
-- 966488613
 subq_0.c0) as subq_1
  where subq_1.c1 <>
-- 336728279
 subq_1.c0), 

jennifer_1 AS (select  
    ref_3.student_id2 as c0, 
    ref_3.student_id as c1, 
    ref_3.student_id as c2, 
    ref_3.student_id as c3, 
    ref_3.student_id as c4, 
    REGEXP_SUBSTR
-- 622993624
(
      cast(ref_3.student_id as DOUBLE),
      cast(ref_3.student_id2 as TEXT)) as c5, 
    case when ref_3.student_id >
-- 1281957436
 ref_3.student_id then ref_3.student_id else ref_3.student_id end
       as c6, 
    ref_3.student_id2 as c7, 
    ref_3.student_id2 as c8, 
    ref_3.student_id as c9
  from 
    students as ref_3
  where ref_3.student_id >=
-- 701807124
 ref_3.student_id)
select  
    subq_2.c0 as c0, 
    2 as c1, 
    subq_2.c2 as c2, 
    case when EXISTS (
        select  
            ref_8.student_id2 as c0
          from 
            students as ref_8
          where ((1=1)) 
            or ((1=1))) then ref_5.student_id else ref_5.student_id end
       as c3
  from 
    students as ref_4
      right join students as ref_5
        right join (select  
              (select student_id2 from students)
                 as c0, 
              ref_6.c1 as c1, 
              ref_6.c2 as c2, 
              (select student_id from students)
                 as c3, 
              ref_6.c3 as c4, 
              ref_6.c0 as c5
            from 
              jennifer_0 as ref_6
            where EXISTS (
              select  
                  ref_7.c1 as c0, 
                  ref_7.c1 as c1
                from 
                  jennifer_0 as ref_7
                where cast(null as TEXT) LIKE
-- 689155066
 cast(null as TEXT))) as subq_2
        on (subq_2.c5 LIKE
-- 1712268428
 ref_5.student_id2)
      on (subq_2.c3 MOD
-- 408671759
 subq_2.c3)
  where subq_2.c3 <
-- 1542106687
 ref_5.student_id
