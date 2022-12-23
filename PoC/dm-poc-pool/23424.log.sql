WITH 
jennifer_0 AS (select  
    (select student_id from students)
       as c0, 
    (select student_id from students)
       as c1, 
    subq_1.c7 as c2, 
    subq_1.c10 as c3, 
    ATAN2
-- 84938416
(
      cast(subq_1.c5 as DOUBLE),
      cast(subq_1.c11 as DOUBLE)) as c4, 
    subq_1.c5 as c5, 
    subq_1.c9 as c6
  from 
    (select  
          subq_0.c4 as c0, 
          subq_0.c0 as c1, 
          subq_0.c0 as c2, 
          subq_0.c3 as c3, 
          subq_0.c3 as c4, 
          subq_0.c3 as c5, 
          subq_0.c3 as c6, 
          subq_0.c4 as c7, 
          subq_0.c4 as c8, 
          subq_0.c2 as c9, 
          subq_0.c4 as c10, 
          subq_0.c3 as c11, 
          subq_0.c3 as c12, 
          subq_0.c4 as c13, 
          subq_0.c0 as c14
        from 
          (select  
                (select student_id2 from students)
                   as c0, 
                ref_0.student_id as c1, 
                ref_0.student_id2 as c2, 
                ref_0.student_id as c3, 
                ref_0.student_id2 as c4
              from 
                students as ref_0
              where EXISTS (
                select  
                    ref_0.student_id2 as c0, 
                    ref_1.student_id2 as c1, 
                    ref_1.student_id2 as c2
                  from 
                    students as ref_1
                  where (1=1))) as subq_0
        where cast(null as DOUBLE) !=
-- 829056151
 subq_0.c1) as subq_1
  where subq_1.c11 !=
-- 829056151
 case when ((subq_1.c5 ==
-- 299872531
 subq_1.c5) 
          or (subq_1.c5 LIKE
-- 1730888980
 subq_1.c4)) 
        and (subq_1.c0 LIKE
-- 1767261420
 subq_1.c1) then cast(null as DOUBLE) else cast(null as DOUBLE) end
      ), 

jennifer_1 AS (select  
    subq_3.c0 as c0
  from 
    (select  
          case when EXISTS (
              select  
                  subq_2.c14 as c0, 
                  subq_2.c10 as c1, 
                  subq_2.c14 as c2, 
                  subq_2.c4 as c3, 
                  (select student_id from students)
                     as c4, 
                  subq_2.c1 as c5, 
                  subq_2.c14 as c6, 
                  ref_3.student_id as c7, 
                  96 as c8, 
                  38 as c9, 
                  subq_2.c4 as c10, 
                  subq_2.c13 as c11, 
                  subq_2.c1 as c12, 
                  48 as c13
                from 
                  students as ref_3
                where subq_2.c1 LIKE
-- 1767261420
 subq_2.c13) then subq_2.c13 else subq_2.c13 end
             as c0, 
          (select student_id2 from students)
             as c1
        from 
          (select  
                ref_2.student_id as c0, 
                ref_2.student_id2 as c1, 
                ref_2.student_id as c2, 
                ref_2.student_id as c3, 
                ref_2.student_id as c4, 
                ref_2.student_id2 as c5, 
                ref_2.student_id2 as c6, 
                ref_2.student_id as c7, 
                62 as c8, 
                ref_2.student_id2 as c9, 
                6 as c10, 
                ref_2.student_id as c11, 
                ref_2.student_id as c12, 
                ref_2.student_id2 as c13, 
                ref_2.student_id as c14
              from 
                students as ref_2
              where ref_2.student_id2 is not NULL) as subq_2
        where EXISTS (
          select  
              subq_2.c14 as c0
            from 
              students as ref_4
                inner join students as ref_5
                on (subq_2.c12 <>
-- 2052854602
 subq_2.c7)
            where (subq_2.c6 LIKE
-- 650376838
 subq_2.c14) 
              and ((subq_2.c2 <
-- 2008572202
 subq_2.c4) 
                or (subq_2.c2 >=
-- 498900178
 (select student_id from students)
                    )))) as subq_3
  where ROUND
-- 1083651148
(
      cast(subq_3.c0 as TEXT),
      cast(cast(null as DOUBLE) as DOUBLE)) <>
-- 2052854602
 cast(coalesce(cast(null as DOUBLE),
      case when (1<>1) then cast(nullif(case when (subq_3.c0 is not NULL) 
              and (subq_3.c0 LIKE
-- 650376838
 (select student_id from students)
                  ) then cast(null as DOUBLE) else cast(null as DOUBLE) end
            ,
          (select student_id from students)
            ) as DOUBLE) else cast(nullif(case when (subq_3.c0 is not NULL) 
              and (subq_3.c0 LIKE
-- 650376838
 (select student_id from students)
                  ) then cast(null as DOUBLE) else cast(null as DOUBLE) end
            ,
          (select student_id from students)
            ) as DOUBLE) end
        ) as DOUBLE)), 

jennifer_2 AS (select  
    ref_6.student_id2 as c0
  from 
    students as ref_6
  where ref_6.student_id >=
-- 498900178
 ref_6.student_id)
select  
    subq_4.c0 as c0, 
    case when ref_8.c0 is NULL then case when subq_4.c0 MOD
-- 2093428923
 subq_4.c0 then subq_4.c0 else subq_4.c0 end
         else case when subq_4.c0 MOD
-- 2093428923
 subq_4.c0 then subq_4.c0 else subq_4.c0 end
         end
       as c1, 
    subq_4.c0 as c2, 
    subq_4.c0 as c3, 
    subq_4.c0 as c4
  from 
    (select  
            ref_7.c5 as c0
          from 
            jennifer_0 as ref_7
          where ref_7.c3 is NULL) as subq_4
      left join jennifer_1 as ref_8
      on (ref_8.c0 LIKE
-- 650376838
 subq_4.c0)
  where (1<>1)
