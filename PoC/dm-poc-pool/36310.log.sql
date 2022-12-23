WITH 
jennifer_0 AS (select  
    (select xxxxxxxx from students3)
       as c0
  from 
    (select  
          ref_0.student_id as c0, 
          ref_0.student_id3 as c1
        from 
          students as ref_0
        where ref_0.student_id3 LIKE
-- 1903180548
 ref_0.student_id3) as subq_0
  where subq_0.c1 <=
-- 849982271
 subq_0.c1), 

jennifer_1 AS (select  
    subq_1.c1 as c0, 
    subq_1.c1 as c1, 
    subq_1.c0 as c2, 
    subq_1.c0 as c3, 
    subq_1.c0 as c4, 
    subq_1.c1 as c5, 
    REPLICATE
-- 1778480021
(
      cast(43 as INT),
      cast(94 as INT)) as c6, 
    (select student_id2 from students)
       as c7, 
    subq_1.c1 as c8, 
    subq_1.c1 as c9, 
    81 as c10, 
    subq_1.c1 as c11, 
    subq_1.c1 as c12, 
    25 as c13, 
    subq_1.c0 as c14, 
    subq_1.c0 as c15, 
    SUBSTR
-- 417236053
(
      cast(case when ((((1<>1)) 
              or (((select student_id from students)
                     >
-- 1541618460
 (select student_id from students)
                    ) 
                and ((1<>1)))) 
            or (38 is not NULL)) 
          and ((select student_id from students)
               ==
-- 1002044819
 82) then cast(null as TEXT) else cast(null as TEXT) end
         as TEXT)) as c16
  from 
    (select  
          case when EXISTS (
              select  
                  ref_1.xxxxxxxx as c0, 
                  ref_1.xxxxxxxx as c1, 
                  ref_1.xxxxxxxx as c2, 
                  (select student_id2 from students)
                     as c3, 
                  ref_2.xxxxxxxx as c4, 
                  ref_2.xxxxxxxx as c5, 
                  88 as c6, 
                  ref_1.xxxxxxxx as c7, 
                  ref_1.xxxxxxxx as c8, 
                  ref_2.xxxxxxxx as c9, 
                  ref_2.xxxxxxxx as c10, 
                  ref_2.xxxxxxxx as c11, 
                  ref_1.xxxxxxxx as c12, 
                  ref_1.xxxxxxxx as c13, 
                  ref_2.xxxxxxxx as c14, 
                  ref_1.xxxxxxxx as c15
                from 
                  students3 as ref_2
                where (((ref_2.xxxxxxxx LIKE
-- 953401014
 ref_2.xxxxxxxx) 
                      or (ref_2.xxxxxxxx LIKE
-- 1740528221
 (select student_id from students)
                          )) 
                    or (8 >=
-- 1517725050
 58)) 
                  or ((select student_id from students)
                       !=
-- 608852481
 36)) then ref_1.xxxxxxxx else ref_1.xxxxxxxx end
             as c0, 
          ref_1.xxxxxxxx as c1
        from 
          students3 as ref_1
        where (select student_id from students)
             <=
-- 849982271
 9) as subq_1
  where subq_1.c0 LIKE
-- 1740528221
 case when 15 !=
-- 608852481
 98 then case when (select student_id from students)
             LIKE
-- 42097660
 subq_1.c0 then 10 else 10 end
         else case when (select student_id from students)
             LIKE
-- 42097660
 subq_1.c0 then 10 else 10 end
         end
      ), 

jennifer_2 AS (select  
    subq_2.c0 as c0, 
    subq_2.c2 as c1, 
    subq_2.c0 as c2, 
    subq_2.c2 as c3, 
    subq_2.c2 as c4, 
    subq_2.c0 as c5, 
    subq_2.c2 as c6, 
    (select xxxxxxxx from students3)
       as c7
  from 
    (select  
          (select xxxxxxxx from students3)
             as c0, 
          77 as c1, 
          ref_3.xxxxxxxx as c2, 
          ref_3.xxxxxxxx as c3, 
          57 as c4
        from 
          students3 as ref_3
        where ref_3.xxxxxxxx is NULL) as subq_2
  where UCASE
-- 387158031
(
      cast(subq_2.c0 as TEXT)) =
-- 2043792559
 subq_2.c4), 

jennifer_3 AS (select  
    ref_8.xxxxxxxx as c0, 
    ref_7.student_id2 as c1
  from 
    students as ref_4
      inner join students as ref_5
          inner join students as ref_6
              right join students as ref_7
                inner join students3 as ref_8
                on ((1=1))
              on (ref_8.xxxxxxxx is not NULL)
            right join students3 as ref_9
              inner join students as ref_10
              on (ref_10.student_id2 >
-- 1541618460
 ref_10.student_id)
            on (ref_7.student_id >
-- 1541618460
 ref_10.student_id3)
          on (ref_9.xxxxxxxx LIKE
-- 1740528221
 ref_6.student_id)
        left join students as ref_11
        on (ref_6.student_id is not NULL)
      on (ref_4.student_id3 = ref_5.student_id )
  where ref_11.student_id2 LIKE
-- 42097660
 ref_9.xxxxxxxx)
select  
    ref_14.c0 as c0, 
    ref_14.c0 as c1, 
    subq_3.c0 as c2, 
    case when (ref_12.c0 is NULL) 
        or (ref_12.c1 <=
-- 849982271
 subq_3.c1) then subq_3.c0 else subq_3.c0 end
       as c3, 
    ref_12.c1 as c4
  from 
    jennifer_3 as ref_12
        left join jennifer_2 as ref_13
          right join jennifer_0 as ref_14
          on ((select student_id from students)
                 LIKE
-- 1903180548
 31)
        on (33 >
-- 1541618460
 16)
      inner join (select  
            ref_16.c11 as c0, 
            ref_15.student_id as c1
          from 
            students as ref_15
              right join jennifer_1 as ref_16
              on (ref_15.student_id2 = ref_16.c7 )
          where ref_16.c7 <
-- 848287600
 (select student_id from students)
              ) as subq_3
      on (ref_14.c0 is not NULL)
  where ref_12.c1 <=
-- 849982271
 subq_3.c1
