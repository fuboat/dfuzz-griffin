WITH 
jennifer_0 AS (select  
    subq_0.c6 as c0, 
    subq_0.c1 as c1
  from 
    (select  
            ref_0.student_id2 as c0, 
            ref_0.student_id as c1, 
            ref_0.student_id2 as c2, 
            (select student_id2 from students)
               as c3, 
            ref_0.student_id2 as c4, 
            (select student_id from students)
               as c5, 
            ref_0.student_id2 as c6, 
            ref_0.student_id2 as c7, 
            ref_0.student_id2 as c8, 
            ref_0.student_id2 as c9, 
            ref_0.student_id as c10
          from 
            students as ref_0
          where ref_0.student_id2 is not NULL) as subq_0
      left join (select  
            ref_1.student_id2 as c0, 
            ref_3.student_id as c1, 
            ref_2.student_id2 as c2, 
            ref_2.student_id as c3
          from 
            students as ref_1
              right join students as ref_2
                inner join students as ref_3
                on (ref_2.student_id is not NULL)
              on ((((1=1)) 
                    and (ref_3.student_id2 LIKE
-- 400029408
 ref_1.student_id2)) 
                  or (ref_3.student_id <
-- 152231611
 ref_1.student_id))
          where (1<>1)) as subq_1
      on (subq_0.c2 is not NULL)
  where (subq_0.c10 MOD
-- 1335445327
 subq_1.c3) 
    and (subq_1.c1 =
-- 1450751574
 subq_1.c3)), 

jennifer_1 AS (select  
    ExtractValue
-- 1942980210
(
      cast(subq_2.c0 as DOUBLE),
      cast(case when (1=1) then case when subq_2.c0 <
-- 152231611
 subq_2.c0 then (select student_id2 from students)
             else (select student_id2 from students)
             end
           else case when subq_2.c0 <
-- 152231611
 subq_2.c0 then (select student_id2 from students)
             else (select student_id2 from students)
             end
           end
         as TEXT)) as c0, 
    subq_2.c0 as c1, 
    subq_2.c0 as c2, 
    subq_2.c0 as c3, 
    68 as c4, 
    subq_2.c0 as c5, 
    (select student_id2 from students)
       as c6, 
    subq_2.c0 as c7, 
    subq_2.c0 as c8, 
    subq_2.c0 as c9, 
    subq_2.c0 as c10, 
    subq_2.c0 as c11
  from 
    (select  
          case when (EXISTS (
                select  
                    ref_4.student_id2 as c0
                  from 
                    students as ref_5
                  where (ref_5.student_id LIKE
-- 619736808
 ref_5.student_id2) 
                    and ((select student_id from students)
                         <>
-- 1604227644
 ref_4.student_id))) 
              or (EXISTS (
                select  
                    ref_6.student_id as c0, 
                    ref_4.student_id2 as c1, 
                    ref_4.student_id as c2, 
                    ref_4.student_id as c3, 
                    ref_6.student_id as c4, 
                    43 as c5, 
                    ref_4.student_id as c6, 
                    ref_4.student_id as c7, 
                    ref_4.student_id2 as c8, 
                    ref_4.student_id as c9
                  from 
                    students as ref_6
                  where cast(null as DOUBLE) LIKE
-- 2138097522
 ref_4.student_id)) then ref_4.student_id else ref_4.student_id end
             as c0
        from 
          students as ref_4
        where EXISTS (
          select  
              ref_7.student_id2 as c0
            from 
              students as ref_7
            where (((ref_7.student_id2 is NULL) 
                  and (ref_7.student_id is NULL)) 
                and (ref_7.student_id2 LIKE
-- 1247017792
 ref_7.student_id)) 
              and ((ref_7.student_id ==
-- 1821575972
 cast(null as DOUBLE)) 
                and ((ref_7.student_id2 is not NULL) 
                  or ((1=1)))))) as subq_2
  where (((subq_2.c0 MOD
-- 1335445327
 cast(null as DOUBLE)) 
        and (subq_2.c0 LIKE
-- 2138097522
 case when (select student_id from students)
                 MOD
-- 1335445327
 subq_2.c0 then subq_2.c0 else subq_2.c0 end
            )) 
      and (subq_2.c0 is not NULL)) 
    and (((1<>1)) 
      or (subq_2.c0 LIKE
-- 2138097522
 subq_2.c0)))
select  
    subq_3.c3 as c0, 
    ref_8.c4 as c1, 
    ref_10.c0 as c2, 
    ref_10.c7 as c3, 
    ref_8.c7 as c4, 
    subq_3.c5 as c5, 
    subq_3.c1 as c6, 
    case when ((select student_id2 from students)
             is not NULL) 
        and ((ref_8.c1 !=
-- 863462405
 ref_8.c10) 
          or ((ref_10.c7 LIKE
-- 619736808
 ref_8.c6) 
            and ((ref_8.c2 !=
-- 863462405
 ref_10.c8) 
              or (ref_8.c0 is NULL)))) then cast(coalesce(ref_10.c0,
        subq_3.c6) as TEXT) else cast(coalesce(ref_10.c0,
        subq_3.c6) as TEXT) end
       as c7, 
    ref_9.c0 as c8, 
    ref_8.c0 as c9, 
    (select student_id from students)
       as c10, 
    case when ((ref_10.c2 !=
-- 863462405
 ref_10.c5) 
          or (ref_8.c9 ==
-- 1821575972
 ref_10.c1)) 
        or (ref_10.c2 <=
-- 1643748889
 cast(null as DOUBLE)) then case when (1=1) then ref_8.c3 else ref_8.c3 end
         else case when (1=1) then ref_8.c3 else ref_8.c3 end
         end
       as c11, 
    subq_3.c5 as c12, 
    ref_10.c3 as c13
  from 
    jennifer_1 as ref_8
          inner join jennifer_0 as ref_9
          on (ref_8.c1 !=
-- 863462405
 cast(null as DOUBLE))
        left join jennifer_1 as ref_10
        on (ref_9.c1 MOD
-- 1335445327
 ref_10.c5)
      left join (select  
            ref_11.student_id2 as c0, 
            ref_11.student_id as c1, 
            ref_11.student_id as c2, 
            ref_11.student_id2 as c3, 
            ref_11.student_id as c4, 
            ref_11.student_id2 as c5, 
            ref_11.student_id2 as c6
          from 
            students as ref_11
          where (ref_11.student_id2 is not NULL) 
            or ((ref_11.student_id >=
-- 254003001
 ref_11.student_id) 
              or ((cast(null as DOUBLE) <
-- 152231611
 ref_11.student_id) 
                or (ref_11.student_id =
-- 1450751574
 ref_11.student_id)))) as subq_3
      on ((((ref_10.c5 is not NULL) 
              and ((1<>1))) 
            and ((1=1))) 
          and (subq_3.c6 is NULL))
  where ref_10.c1 <
-- 152231611
 ref_10.c1
