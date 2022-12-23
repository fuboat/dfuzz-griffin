WITH 
jennifer_0 AS (select  
    ref_2.student_id2 as c0, 
    ref_2.student_id as c1
  from 
    (select  
            ref_1.student_id4 as c0, 
            ref_0.student_id4 as c1, 
            ref_1.xxxxxxxx as c2, 
            ref_1.xxxxxxxx as c3, 
            ref_1.student_id4 as c4, 
            ref_1.student_id4 as c5, 
            ref_1.xxxxxxxx as c6, 
            ref_0.ttt as c7, 
            ref_1.student_id4 as c8, 
            ref_0.student_id4 as c9, 
            ref_0.xxxxxxxx as c10
          from 
            students3 as ref_0
              right join students3 as ref_1
              on (ref_0.xxxxxxxx = ref_1.xxxxxxxx )
          where (1=1)) as subq_0
      right join students as ref_2
      on (subq_0.c2 <=
-- 1681778518
 subq_0.c3)
  where subq_0.c7 <=
-- 1334963259
 ascii
-- 1993496591
(
      subq_0.c7)), 

jennifer_1 AS (select  
    (select xxxxxxxx from students3)
       as c0, 
    subq_1.c0 as c1, 
    21 as c2, 
    (select student_id4 from students3)
       as c3
  from 
    (select  
          ref_6.student_id2 as c0, 
          ref_3.student_id2 as c1, 
          ref_6.student_id2 as c2, 
          6 as c3, 
          (select student_id from students)
             as c4, 
          ref_7.student_id4 as c5
        from 
          students as ref_3
              inner join students as ref_4
                right join students as ref_5
                on (null ^
-- 1195391644
 ref_5.student_id)
              on (ref_5.student_id is not NULL)
            left join students as ref_6
              inner join students3 as ref_7
              on ((select student_id from students)
                     >
-- 1704479794
 ref_6.student_id3)
            on (ref_4.student_id3 is not NULL)
        where ref_4.student_id3 is NULL) as subq_1
  where subq_1.c1 >
-- 721378815
 case when ((null >
-- 586213923
 (select xxxxxxxx from students3)
              ) 
          and (subq_1.c0 is NULL)) 
        and (VALUES
-- 1548581199
(
            subq_1.c0) !=
-- 950643646
 (select xxxxxxxx from students3)
            ) then case when (select xxxxxxxx from students3)
             LIKE
-- 1642693763
 null then FORMAT
-- 425356015
(
          case when (1=1) then (select ttt from students3)
               else (select ttt from students3)
               end
            ,
          subq_1.c1) else FORMAT
-- 425356015
(
          case when (1=1) then (select ttt from students3)
               else (select ttt from students3)
               end
            ,
          subq_1.c1) end
         else case when (select xxxxxxxx from students3)
             LIKE
-- 1642693763
 null then FORMAT
-- 425356015
(
          case when (1=1) then (select ttt from students3)
               else (select ttt from students3)
               end
            ,
          subq_1.c1) else FORMAT
-- 425356015
(
          case when (1=1) then (select ttt from students3)
               else (select ttt from students3)
               end
            ,
          subq_1.c1) end
         end
      )
select  
    ref_8.student_id as c0, 
    ref_8.student_id2 as c1
  from 
    students as ref_8
      inner join (select  
              ref_9.c1 as c0, 
              (select ttt from students3)
                 as c1, 
              ref_9.c0 as c2, 
              ref_9.c1 as c3, 
              ref_9.c3 as c4, 
              ref_9.c1 as c5, 
              ref_9.c2 as c6, 
              ref_9.c0 as c7, 
              ref_9.c1 as c8, 
              ref_9.c3 as c9, 
              ref_9.c0 as c10, 
              (select student_id3 from students)
                 as c11, 
              (select student_id2 from students)
                 as c12, 
              5 as c13, 
              ref_9.c2 as c14, 
              ref_9.c3 as c15, 
              ref_9.c2 as c16, 
              ref_9.c2 as c17, 
              ref_9.c3 as c18, 
              ref_9.c3 as c19, 
              (select student_id3 from students)
                 as c20, 
              ref_9.c1 as c21, 
              ref_9.c1 as c22, 
              ref_9.c2 as c23, 
              ref_9.c0 as c24, 
              ref_9.c1 as c25, 
              ref_9.c3 as c26, 
              ref_9.c2 as c27, 
              ref_9.c1 as c28, 
              47 as c29, 
              ref_9.c0 as c30
            from 
              jennifer_1 as ref_9
            where (1<>1)) as subq_2
        right join students as ref_10
        on ((subq_2.c26 is not NULL) 
            or (ref_10.student_id3 <>
-- 481777477
 subq_2.c1))
      on ((subq_2.c7 <
-- 326127904
 subq_2.c7) 
          and (subq_2.c30 !=
-- 1284337230
 subq_2.c24))
  where (EXISTS (
      select  
          ref_15.c0 as c0
        from 
          jennifer_1 as ref_11
            left join students as ref_12
              inner join jennifer_1 as ref_13
                  left join students as ref_14
                  on (ref_14.student_id2 >=
-- 1598117390
 subq_2.c1)
                inner join jennifer_1 as ref_15
                on (subq_2.c1 &&
-- 365140543
 ref_15.c1)
              on (subq_2.c1 XOR
-- 28358419
 (select ttt from students3)
                    )
            on ((1<>1))
        where subq_2.c10 ^
-- 1238403505
 ref_13.c0)) 
    and (((select student_id4 from students3)
           ^
-- 592492803
 subq_2.c2) 
      or (subq_2.c6 |
-- 809790086
 subq_2.c1))
