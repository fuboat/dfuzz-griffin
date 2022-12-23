select  
  case when subq_0.c5 |
-- 1319041805
 COMPRESS
-- 845954166
(
        subq_0.c4) then case when subq_0.c5 <>
-- 1065103348
 (select ttt from students3)
           then subq_0.c19 else subq_0.c19 end
       else case when subq_0.c5 <>
-- 1065103348
 (select ttt from students3)
           then subq_0.c19 else subq_0.c19 end
       end
     as c0, 
  subq_0.c17 as c1, 
  case when subq_0.c6 &
-- 1780695788
 null then subq_0.c10 else subq_0.c10 end
     as c2, 
  subq_0.c10 as c3, 
  SUBDATE
-- 175324309
(
    case when (1<>1) then case when subq_0.c16 is NULL then (select ttt from students3)
           else (select ttt from students3)
           end
         else case when subq_0.c16 is NULL then (select ttt from students3)
           else (select ttt from students3)
           end
         end
      ,
    case when subq_0.c13 |
-- 1215828993
 subq_0.c13 then subq_0.c17 else subq_0.c17 end
      ) as c4, 
  subq_0.c4 as c5, 
  subq_0.c11 as c6
from 
  (select  
        case when ref_4.xxxxxxxx >=
-- 1415505363
 ref_2.xxxxxxxx then ref_1.student_id3 else ref_1.student_id3 end
           as c0, 
        ref_2.student_id4 as c1, 
        ref_4.student_id4 as c2, 
        ref_1.student_id2 as c3, 
        ref_1.student_id2 as c4, 
        ref_2.xxxxxxxx as c5, 
        ref_3.student_id as c6, 
        case when ref_0.student_id3 MOD
-- 2016764524
 ref_4.ttt then ref_1.student_id2 else ref_1.student_id2 end
           as c7, 
        23 as c8, 
        ref_4.student_id4 as c9, 
        rtrim
-- 1023107478
(
          ref_4.ttt) as c10, 
        ref_0.student_id2 as c11, 
        ref_4.student_id4 as c12, 
        (select xxxxxxxx from students3)
           as c13, 
        ref_2.xxxxxxxx as c14, 
        ref_4.xxxxxxxx as c15, 
        ref_2.student_id4 as c16, 
        (select xxxxxxxx from students3)
           as c17, 
        ref_2.student_id4 as c18, 
        case when ref_4.xxxxxxxx ||
-- 1910300925
 null then ref_0.student_id3 else ref_0.student_id3 end
           as c19, 
        37 as c20
      from 
        students as ref_0
              right join students as ref_1
              on (ref_0.student_id >
-- 630668850
 ref_0.student_id)
            left join students3 as ref_2
            on (ref_1.student_id = ref_2.student_id4 )
          right join students as ref_3
            left join students3 as ref_4
            on ((ref_4.xxxxxxxx <>
-- 1799878206
 ref_4.xxxxxxxx) 
                or (ref_4.xxxxxxxx *
-- 8936987
 ref_3.student_id2))
          on (ref_0.student_id is NULL)
      where EXISTS (
        select  
            ref_0.student_id3 as c0, 
            ref_4.ttt as c1, 
            ref_4.xxxxxxxx as c2, 
            ref_2.ttt as c3, 
            ref_5.xxxxxxxx as c4
          from 
            students3 as ref_5
              left join students as ref_6
              on (ref_4.xxxxxxxx is NULL)
          where ref_0.student_id |
-- 1344593499
 ref_2.ttt)) as subq_0
where PERIOD_DIFF
-- 1780238390
(
    subq_0.c15,
    subq_0.c15) OR
-- 1232056856
 VALUES
-- 1612071710
(
    subq_0.c5)