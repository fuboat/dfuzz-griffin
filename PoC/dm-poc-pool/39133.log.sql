WITH 
jennifer_0 AS (select  
    subq_0.c1 as c0, 
    cast(coalesce(subq_0.c4,
      subq_0.c1) as TEXT) as c1, 
    subq_0.c3 as c2
  from 
    (select  
          ref_0.student_id2 as c0, 
          ref_0.student_id2 as c1, 
          ref_0.student_id as c2, 
          case when EXISTS (
              select  
                  ref_1.student_id as c0, 
                  ref_0.student_id as c1, 
                  ref_0.student_id as c2
                from 
                  students as ref_1
                where ref_1.student_id2 LIKE
-- 655819068
 (select student_id2 from students)
                    ) then ref_0.student_id else ref_0.student_id end
             as c3, 
          ref_0.student_id2 as c4
        from 
          students as ref_0
        where ref_0.student_id <>
-- 1150738382
 ref_0.student_id) as subq_0
  where ((((EXISTS (
            select  
                ref_2.student_id as c0
              from 
                students as ref_2
              where ref_2.student_id2 is NULL)) 
          and (EXISTS (
            select  
                ref_3.student_id2 as c0, 
                ref_3.student_id2 as c1, 
                subq_0.c3 as c2, 
                ref_3.student_id as c3
              from 
                students as ref_3
              where (1=1)))) 
        and (subq_0.c3 !=
-- 94852791
 subq_0.c3)) 
      or ((((select student_id from students)
               >=
-- 1344993274
 subq_0.c3) 
          or (subq_0.c2 <=
-- 1325599258
 subq_0.c3)) 
        or (EXISTS (
          select  
              ref_4.student_id2 as c0, 
              subq_0.c0 as c1, 
              subq_0.c4 as c2, 
              subq_0.c0 as c3, 
              ref_4.student_id2 as c4, 
              subq_0.c3 as c5, 
              ref_4.student_id2 as c6, 
              subq_0.c0 as c7, 
              ref_4.student_id2 as c8, 
              ref_4.student_id as c9, 
              ref_4.student_id as c10, 
              subq_0.c0 as c11, 
              subq_0.c4 as c12, 
              ref_4.student_id2 as c13, 
              ref_4.student_id2 as c14, 
              (select student_id2 from students)
                 as c15, 
              ref_4.student_id2 as c16
            from 
              students as ref_4
            where (ref_4.student_id is not NULL) 
              and (subq_0.c3 <>
-- 1150738382
 ref_4.student_id))))) 
    or (EXISTS (
      select  
          ref_5.student_id as c0, 
          subq_0.c3 as c1, 
          subq_0.c4 as c2
        from 
          students as ref_5
        where EXISTS (
          select  
              ref_6.student_id as c0
            from 
              students as ref_6
            where subq_0.c2 <
-- 201389838
 subq_0.c2))))
select  
    ref_11.c0 as c0, 
    case when (cast(null as DOUBLE) >
-- 1835462166
 ref_8.c2) 
        and ((subq_1.c3 MOD
-- 1434655159
 subq_1.c3) 
          and (ref_8.c2 LIKE
-- 1345816050
 subq_1.c4)) then ExtractValue
-- 2071544405
(
        cast(case when EXISTS (
            select  
                ref_11.c1 as c0, 
                subq_1.c0 as c1
              from 
                students as ref_12
              where EXISTS (
                select  
                    ref_11.c0 as c0, 
                    ref_11.c0 as c1
                  from 
                    students as ref_13
                  where subq_1.c3 <>
-- 1150738382
 ref_13.student_id)) then subq_2.c1 else subq_2.c1 end
           as TEXT),
        cast(subq_2.c0 as DOUBLE)) else ExtractValue
-- 2071544405
(
        cast(case when EXISTS (
            select  
                ref_11.c1 as c0, 
                subq_1.c0 as c1
              from 
                students as ref_12
              where EXISTS (
                select  
                    ref_11.c0 as c0, 
                    ref_11.c0 as c1
                  from 
                    students as ref_13
                  where subq_1.c3 <>
-- 1150738382
 ref_13.student_id)) then subq_2.c1 else subq_2.c1 end
           as TEXT),
        cast(subq_2.c0 as DOUBLE)) end
       as c1, 
    subq_2.c0 as c2, 
    ref_8.c1 as c3, 
    subq_2.c1 as c4
  from 
    (select  
                ref_7.c0 as c0, 
                ref_7.c1 as c1, 
                ref_7.c1 as c2, 
                ref_7.c2 as c3, 
                ref_7.c2 as c4
              from 
                jennifer_0 as ref_7
              where ref_7.c2 >=
-- 1344993274
 ref_7.c2) as subq_1
          inner join jennifer_0 as ref_8
          on ((cast(null as DOUBLE) <
-- 201389838
 (select student_id from students)
                  ) 
              or (subq_1.c4 is NULL))
        inner join (select  
              ref_9.student_id as c0, 
              ref_9.student_id2 as c1
            from 
              students as ref_9
                left join students as ref_10
                on (cast(null as DOUBLE) ==
-- 438417072
 ref_10.student_id)
            where ref_9.student_id2 LIKE
-- 1588192086
 ref_10.student_id) as subq_2
        on ((subq_1.c3 >=
-- 1344993274
 subq_2.c0) 
            and (subq_1.c4 LIKE
-- 1345816050
 subq_1.c3))
      inner join jennifer_0 as ref_11
      on (subq_2.c0 = ref_11.c2 )
  where (subq_1.c3 <
-- 201389838
 subq_2.c0) 
    or (cast(coalesce(subq_1.c3,
        subq_1.c3) as DOUBLE) LIKE
-- 1345816050
 ref_8.c2)
