select  
  case when (select ttt from students3)
         /
-- 771151432
 POW
-- 1120090212
(
        subq_0.c2,
        subq_0.c1) then subq_0.c2 else subq_0.c2 end
     as c0, 
  subq_0.c2 as c1, 
  (select student_id4 from students3)
     as c2, 
  subq_0.c4 as c3, 
  subq_0.c1 as c4
from 
  (select  
        ref_8.student_id2 as c0, 
        ref_6.xxxxxxxx as c1, 
        ref_6.xxxxxxxx as c2, 
        ref_8.student_id2 as c3, 
        70 as c4
      from 
        students as ref_0
                right join students as ref_1
                on (null OR
-- 885799631
 null)
              inner join students3 as ref_2
                right join students as ref_3
                on ((select ttt from students3)
                       >=
-- 1277849958
 ref_2.xxxxxxxx)
              on ((1=1))
            inner join students as ref_4
              left join students3 as ref_5
                left join students3 as ref_6
                on (ref_6.xxxxxxxx |
-- 1319041805
 ref_6.ttt)
              on (ref_5.ttt !=
-- 596516649
 ref_5.xxxxxxxx)
            on ((ref_5.ttt is not NULL) 
                or ((select xxxxxxxx from students3)
                     !=
-- 1315634022
 ref_6.xxxxxxxx))
          inner join students as ref_7
              left join students as ref_8
                left join students3 as ref_9
                on (ref_8.student_id2 <>
-- 638422090
 ref_9.ttt)
              on (ref_7.student_id2 = ref_8.student_id )
            left join students3 as ref_10
            on (ref_8.student_id >=
-- 1329132133
 ref_8.student_id3)
          on (ref_10.xxxxxxxx =
-- 917679292
 ref_2.ttt)
      where ref_10.ttt is not NULL) as subq_0
where ((1=1)) 
  or (case when subq_0.c2 *
-- 2142757034
 (select ttt from students3)
           then subq_0.c0 else subq_0.c0 end
       &
-- 1780695788
 repeat
-- 1781507959
(
      case when VALUES
-- 146266066
(
            subq_0.c1) <>
-- 1642548899
 (select ttt from students3)
             then SHA2
-- 1041655229
(
          (select ttt from students3)
            ,
          subq_0.c3) else SHA2
-- 1041655229
(
          (select ttt from students3)
            ,
          subq_0.c3) end
        ,
      subq_0.c2))