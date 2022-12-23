select  
  subq_0.c2 as c0, 
  subq_0.c0 as c1, 
  subq_0.c2 as c2, 
  subq_0.c1 as c3, 
  subq_0.c2 as c4, 
  subq_0.c2 as c5, 
  subq_0.c1 as c6, 
  subq_0.c2 as c7, 
  subq_0.c0 as c8, 
  subq_0.c2 as c9, 
  MAKE_SET
-- 1322633623
(
    subq_0.c1,
    subq_0.c0) as c10, 
  subq_0.c1 as c11, 
  case when (null !=
-- 1804289383
 null) 
      or (case when EXISTS (
            select  
                ref_5.student_id as c0
              from 
                students as ref_5
              where subq_0.c0 is NULL) then nullif((select ttt from students3)
              ,
            (select ttt from students3)
              ) else nullif((select ttt from students3)
              ,
            (select ttt from students3)
              ) end
           ^
-- 1302539390
 null) then subq_0.c1 else subq_0.c1 end
     as c12, 
  subq_0.c0 as c13, 
  case when (EXISTS (
        select  
            subq_0.c0 as c0, 
            (select ttt from students3)
               as c1, 
            ref_6.xxxxxxxx as c2, 
            subq_0.c2 as c3
          from 
            students3 as ref_6
          where EXISTS (
            select  
                ref_7.student_id4 as c0
              from 
                students3 as ref_7
              where (1=1)))) 
      or (subq_0.c2 |
-- 1344593499
 subq_0.c0) then subq_0.c0 else subq_0.c0 end
     as c14, 
  subq_0.c1 as c15, 
  subq_0.c0 as c16, 
  subq_0.c2 as c17, 
  subq_0.c2 as c18, 
  subq_0.c1 as c19, 
  subq_0.c0 as c20, 
  subq_0.c0 as c21, 
  subq_0.c2 as c22, 
  subq_0.c2 as c23, 
  bit_length
-- 1499893403
(
    subq_0.c0) as c24, 
  subq_0.c1 as c25
from 
  (select  
        ref_3.xxxxxxxx as c0, 
        case when ref_0.student_id3 !=
-- 1365180540
 ref_2.student_id then (select xxxxxxxx from students3)
             else (select xxxxxxxx from students3)
             end
           as c1, 
        ref_0.student_id as c2
      from 
        students as ref_0
          inner join students as ref_1
            inner join students as ref_2
              left join students3 as ref_3
              on (ref_3.student_id4 <
-- 722308542
 ref_3.xxxxxxxx)
            on (ref_2.student_id2 is NULL)
          on (ref_0.student_id3 = ref_1.student_id )
      where EXISTS (
        select  
            ref_0.student_id as c0, 
            ref_2.student_id as c1, 
            89 as c2, 
            99 as c3, 
            ref_0.student_id2 as c4, 
            ref_0.student_id as c5, 
            ref_1.student_id2 as c6, 
            ref_1.student_id2 as c7, 
            ref_1.student_id2 as c8
          from 
            students3 as ref_4
          where ref_1.student_id3 is NULL)) as subq_0
where subq_0.c0 *
-- 1911165193
 VALUES
-- 472493080
(
    subq_0.c2)