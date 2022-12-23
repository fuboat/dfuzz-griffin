WITH 
jennifer_0 AS (select  
    subq_0.c11 as c0, 
    subq_0.c10 as c1
  from 
    (select  
          (select xxxxxxxx from students3)
             as c0, 
          ref_0.student_id3 as c1, 
          ref_0.student_id as c2, 
          ref_1.student_id as c3, 
          ref_1.student_id3 as c4, 
          ref_1.student_id2 as c5, 
          ref_1.student_id as c6, 
          ref_1.student_id as c7, 
          ref_0.student_id3 as c8, 
          pow
-- 1060804329
(
            ref_1.student_id3,
            ref_0.student_id2) as c9, 
          ref_0.student_id as c10, 
          ref_1.student_id3 as c11
        from 
          students as ref_0
            inner join students as ref_1
            on ((1=1))
        where (ref_0.student_id is not NULL) 
          or ((1=1))) as subq_0
  where (1=1)), 

jennifer_1 AS (select  
    case when (select ttt from students3)
           is NULL then (select student_id from students)
         else (select student_id from students)
         end
       as c0, 
    ref_4.student_id3 as c1
  from 
    students3 as ref_2
      left join students3 as ref_3
            left join students as ref_4
                inner join students as ref_5
                on ((1=1))
              right join students as ref_6
              on ((((select xxxxxxxx from students3)
                         &&
-- 269455306
 ref_6.student_id3) 
                    or ((select xxxxxxxx from students3)
                         =
-- 1414647625
 ref_4.student_id3)) 
                  and (ref_5.student_id3 is not NULL))
            on (ref_3.ttt is not NULL)
          inner join students as ref_7
          on (ref_3.ttt &
-- 610515434
 ref_4.student_id2)
        left join students as ref_8
          right join students as ref_9
          on ((select ttt from students3)
                 <
-- 601385644
 null)
        on (ref_5.student_id3 &
-- 752392754
 92)
      on (ref_9.student_id is not NULL)
  where ref_8.student_id3 /
-- 1605908235
 ref_3.ttt), 

jennifer_2 AS (select  
    (select student_id4 from students3)
       as c0, 
    subq_2.c9 as c1, 
    nullif(subq_2.c1,
      subq_2.c0) as c2, 
    subq_2.c3 as c3, 
    subq_2.c9 as c4, 
    subq_2.c1 as c5, 
    (select student_id2 from students)
       as c6
  from 
    (select  
          subq_1.c1 as c0, 
          subq_1.c0 as c1, 
          subq_1.c1 as c2, 
          subq_1.c2 as c3, 
          subq_1.c1 as c4, 
          case when (select xxxxxxxx from students3)
                 <
-- 889023311
 (select xxxxxxxx from students3)
                 then subq_1.c1 else subq_1.c1 end
             as c5, 
          subq_1.c1 as c6, 
          subq_1.c2 as c7, 
          subq_1.c0 as c8, 
          subq_1.c1 as c9
        from 
          (select  
                ref_11.student_id3 as c0, 
                ref_10.student_id4 as c1, 
                ref_11.student_id3 as c2
              from 
                students3 as ref_10
                  inner join students as ref_11
                  on (ref_10.xxxxxxxx <>
-- 1799878206
 ref_10.xxxxxxxx)
              where ref_10.ttt =
-- 1797073940
 ref_10.xxxxxxxx) as subq_1
        where null /
-- 1432114613
 (select ttt from students3)
            ) as subq_2
  where (subq_2.c7 is not NULL) 
    and ((subq_2.c2 <>
-- 1856669179
 (select xxxxxxxx from students3)
          ) 
      or (nullif((select xxxxxxxx from students3)
            ,
          (select xxxxxxxx from students3)
            ) LIKE
-- 389040743
 (select ttt from students3)
          )))
select  
    ref_13.c1 as c0, 
    ref_14.xxxxxxxx as c1, 
    ref_14.xxxxxxxx as c2, 
    ref_13.c0 as c3, 
    ref_13.c1 as c4, 
    ref_14.xxxxxxxx as c5, 
    (select ttt from students3)
       as c6, 
    LTRIM
-- 371591002
(
      ref_14.xxxxxxxx) as c7, 
    ref_12.ttt as c8, 
    ref_12.xxxxxxxx as c9, 
    ref_14.ttt as c10, 
    ref_12.xxxxxxxx as c11, 
    ref_12.ttt as c12, 
    ref_14.xxxxxxxx as c13
  from 
    students3 as ref_12
      right join jennifer_1 as ref_13
        inner join students3 as ref_14
        on ((1=1))
      on (ref_12.xxxxxxxx >=
-- 1034514500
 ref_14.ttt)
  where case when null *
-- 350322227
 ref_12.xxxxxxxx then VALUES
-- 588965557
(
        ref_13.c0) else VALUES
-- 588965557
(
        ref_13.c0) end
       &
-- 610515434
 ref_12.student_id4
