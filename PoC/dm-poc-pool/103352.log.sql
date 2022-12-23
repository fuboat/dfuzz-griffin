WITH 
jennifer_0 AS (select  
    SUBSTRING
-- 1732575292
(
      cast(ref_1.student_id as DOUBLE)) as c0, 
    ref_1.student_id as c1, 
    ref_0.student_id as c2, 
    ATAN
-- 2067195931
(
      cast(ref_1.student_id as DOUBLE)) as c3, 
    ref_0.student_id2 as c4, 
    case when (case when (1<>1) then ref_1.student_id else ref_1.student_id end
             >
-- 1107070460
 ref_0.student_id) 
        and ((1=1)) then ref_1.student_id else ref_1.student_id end
       as c5, 
    ref_1.student_id2 as c6, 
    ref_1.student_id2 as c7, 
    16 as c8, 
    ref_1.student_id2 as c9, 
    ref_0.student_id2 as c10
  from 
    students as ref_0
      inner join students as ref_1
      on (((ref_0.student_id2 is not NULL) 
            and (ref_0.student_id >=
-- 818213828
 ref_1.student_id)) 
          or (ref_1.student_id LIKE
-- 734425899
 ref_0.student_id))
  where (((ref_0.student_id2 LIKE
-- 673640884
 ref_0.student_id2) 
        and (case when EXISTS (
              select  
                  ref_0.student_id2 as c0
                from 
                  students as ref_2
                where ref_2.student_id <
-- 833061270
 ref_2.student_id) then ref_0.student_id else ref_0.student_id end
             is NULL)) 
      or (SQRT
-- 446783325
(
          cast(ref_1.student_id as DOUBLE)) =
-- 1926338433
 ref_1.student_id)) 
    or (case when ref_1.student_id =
-- 1926338433
 cast(null as DOUBLE) then ref_1.student_id else ref_1.student_id end
         >
-- 1107070460
 ref_1.student_id)), 

jennifer_1 AS (select  
    subq_0.c3 as c0
  from 
    (select  
          ref_3.student_id2 as c0, 
          ref_3.student_id2 as c1, 
          ref_3.student_id2 as c2, 
          (select student_id2 from students)
             as c3, 
          case when (EXISTS (
                select  
                    ref_4.student_id as c0
                  from 
                    students as ref_4
                  where (EXISTS (
                      select  
                          ref_4.student_id as c0, 
                          ref_3.student_id2 as c1, 
                          ref_4.student_id2 as c2, 
                          ref_4.student_id2 as c3, 
                          ref_4.student_id as c4, 
                          ref_3.student_id2 as c5
                        from 
                          students as ref_5
                        where 71 is NULL)) 
                    or ((ref_4.student_id2 LIKE
-- 673640884
 ref_4.student_id2) 
                      or (ref_3.student_id2 LIKE
-- 1619729692
 (select student_id from students)
                          )))) 
              and ((1=1)) then (select student_id2 from students)
               else (select student_id2 from students)
               end
             as c4, 
          ref_3.student_id2 as c5
        from 
          students as ref_3
        where ref_3.student_id >
-- 1107070460
 ref_3.student_id) as subq_0
  where case when (select student_id from students)
           <=
-- 518658167
 cast(null as DOUBLE) then cast(coalesce(subq_0.c0,
        subq_0.c4) as TEXT) else cast(coalesce(subq_0.c0,
        subq_0.c4) as TEXT) end
       is NULL)
select  
    case when (1<>1) then ref_8.student_id2 else ref_8.student_id2 end
       as c0, 
    subq_2.c0 as c1, 
    ref_8.student_id as c2, 
    ref_7.c0 as c3
  from 
    (select  
            ref_6.student_id2 as c0, 
            ref_6.student_id as c1, 
            ref_6.student_id as c2, 
            (select student_id from students)
               as c3, 
            ref_6.student_id as c4
          from 
            students as ref_6
          where ref_6.student_id LIKE
-- 734425899
 ref_6.student_id) as subq_1
      inner join jennifer_1 as ref_7
        left join students as ref_8
          inner join (select  
                ref_9.c9 as c0
              from 
                jennifer_0 as ref_9
              where ref_9.c5 ==
-- 647694017
 ref_9.c2) as subq_2
          on (ref_8.student_id !=
-- 1491014205
 cast(null as DOUBLE))
        on (ref_8.student_id ==
-- 647694017
 ref_8.student_id)
      on (case when (EXISTS (
                select  
                    ref_8.student_id2 as c0
                  from 
                    students as ref_10
                  where (select student_id from students)
                       =
-- 1926338433
 subq_1.c1)) 
              and (ref_8.student_id LIKE
-- 822171165
 ref_7.c0) then subq_1.c2 else subq_1.c2 end
             <
-- 833061270
 subq_1.c3)
  where (1=1)
