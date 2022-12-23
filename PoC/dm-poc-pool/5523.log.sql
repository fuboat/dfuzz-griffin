WITH 
jennifer_0 AS (select  
    21 as c0, 
    SUBSTRING
-- 1281944976
(
      cast((select student_id2 from students)
         as TEXT),
      cast(cast(null as DOUBLE) as DOUBLE)) as c1, 
    subq_0.c2 as c2, 
    subq_0.c3 as c3, 
    subq_0.c2 as c4, 
    subq_0.c2 as c5, 
    subq_0.c1 as c6
  from 
    (select  
          ref_0.student_id2 as c0, 
          case when EXISTS (
              select  
                  ref_1.student_id as c0, 
                  ref_1.student_id2 as c1
                from 
                  students as ref_1
                where (ref_1.student_id LIKE
-- 415522325
 ref_0.student_id) 
                  and ((1<>1))) then ref_0.student_id else ref_0.student_id end
             as c1, 
          ref_0.student_id as c2, 
          ref_0.student_id2 as c3
        from 
          students as ref_0
        where ref_0.student_id ==
-- 1916250774
 ref_0.student_id) as subq_0
  where ((1=1)) 
    and (subq_0.c1 <>
-- 1000372555
 case when subq_0.c2 >=
-- 870305000
 case when (subq_0.c2 !=
-- 242588954
 subq_0.c1) 
              and (subq_0.c1 <>
-- 1000372555
 (select student_id from students)
                  ) then subq_0.c2 else subq_0.c2 end
             then subq_0.c2 else subq_0.c2 end
        )), 

jennifer_1 AS (select  
    subq_1.c1 as c0
  from 
    (select  
            ref_2.student_id2 as c0, 
            ref_2.student_id as c1, 
            ref_2.student_id as c2
          from 
            students as ref_2
          where ref_2.student_id LIKE
-- 1799560997
 ref_2.student_id2) as subq_1
      left join students as ref_3
      on (subq_1.c2 = ref_3.student_id )
  where (ref_3.student_id <
-- 1151297278
 ref_3.student_id) 
    and (ref_3.student_id >=
-- 870305000
 subq_1.c2))
select  
    INSTR
-- 1922757472
(
      cast(subq_3.c1 as TEXT),
      cast((select student_id2 from students)
         as TEXT)) as c0
  from 
    jennifer_0 as ref_4
          left join (select  
                (select student_id from students)
                   as c0, 
                ref_5.student_id2 as c1, 
                ref_5.student_id as c2
              from 
                students as ref_5
              where (ref_5.student_id ==
-- 1916250774
 ref_5.student_id) 
                or (ref_5.student_id2 LIKE
-- 1446648412
 ref_5.student_id2)) as subq_2
          on (((ref_4.c3 LIKE
-- 1446648412
 ref_4.c3) 
                and ((1=1))) 
              and ((1<>1)))
        right join (select  
              84 as c0, 
              ref_6.student_id2 as c1, 
              ref_6.student_id2 as c2, 
              ref_6.student_id as c3, 
              ref_6.student_id2 as c4, 
              ref_6.student_id as c5
            from 
              students as ref_6
            where ref_6.student_id >=
-- 870305000
 ref_6.student_id) as subq_3
        on (((1=1)) 
            or (subq_3.c2 LIKE
-- 1446648412
 subq_3.c4))
      right join (select  
            ref_7.c6 as c0, 
            ref_7.c5 as c1
          from 
            jennifer_0 as ref_7
          where ref_7.c2 <=
-- 1434322197
 ref_7.c6) as subq_4
      on (ref_4.c5 = subq_4.c0 )
  where (cast(nullif(subq_4.c1,
        ref_4.c5) as DOUBLE) LIKE
-- 415522325
 ref_4.c5) 
    or (subq_3.c1 is not NULL)
