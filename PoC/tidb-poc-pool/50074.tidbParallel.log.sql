select  
  greatest
-- 1394577775
(
    case when subq_0.c6 /
-- 616589339
 nullif(null,
          case when EXISTS (
              select  
                  subq_0.c0 as c0, 
                  2 as c1, 
                  subq_0.c1 as c2, 
                  subq_0.c8 as c3, 
                  subq_0.c6 as c4
                from 
                  students3 as ref_15
                where (null |
-- 932884083
 subq_0.c2) 
                  or ((subq_0.c1 &&
-- 1217568547
 subq_0.c1) 
                    and (((subq_0.c6 LIKE
-- 1712378612
 subq_0.c6) 
                        or ((1<>1))) 
                      and ((1=1))))) then null else null end
            ) then (select ttt from students3)
         else (select ttt from students3)
         end
      ,
    case when (subq_0.c6 <=
-- 1362332345
 case when EXISTS (
              select  
                  ref_16.ttt as c0, 
                  subq_0.c4 as c1, 
                  subq_0.c0 as c2, 
                  ref_16.xxxxxxxx as c3, 
                  subq_0.c6 as c4, 
                  subq_0.c8 as c5, 
                  subq_0.c2 as c6
                from 
                  students3 as ref_16
                where (1<>1)) then (select ttt from students3)
               else (select ttt from students3)
               end
            ) 
        and ((EXISTS (
            select  
                ref_17.student_id4 as c0, 
                subq_0.c5 as c1
              from 
                students3 as ref_17
              where (ref_17.xxxxxxxx <>
-- 1721446521
 ref_17.ttt) 
                and (ref_17.ttt /
-- 98666793
 ref_17.ttt))) 
          or ((select ttt from students3)
               AND
-- 1066926180
 (select ttt from students3)
              )) then (select student_id from students)
         else (select student_id from students)
         end
      ) as c0, 
  nullif(subq_0.c6,
    subq_0.c6) as c1, 
  subq_0.c6 as c2, 
  case when subq_0.c6 AND
-- 1131915331
 subq_0.c1 then (select ttt from students3)
       else (select ttt from students3)
       end
     as c3, 
  subq_0.c5 as c4, 
  case when subq_0.c3 &
-- 177149193
 case when ((1=1)) 
          or (subq_0.c6 XOR
-- 1348408099
 subq_0.c6) then case when (null <
-- 1804854228
 subq_0.c2) 
            or (subq_0.c6 AND
-- 809044911
 subq_0.c6) then null else null end
           else case when (null <
-- 1804854228
 subq_0.c2) 
            or (subq_0.c6 AND
-- 809044911
 subq_0.c6) then null else null end
           end
         then subq_0.c6 else subq_0.c6 end
     as c5, 
  19 as c6, 
  subq_0.c5 as c7, 
  subq_0.c3 as c8, 
  subq_0.c4 as c9
from 
  (select  
        ref_0.student_id as c0, 
        ref_7.student_id2 as c1, 
        ref_7.student_id2 as c2, 
        ref_3.student_id as c3, 
        ref_1.student_id2 as c4, 
        ref_1.student_id2 as c5, 
        ref_4.xxxxxxxx as c6, 
        ref_5.student_id as c7, 
        ref_1.student_id2 as c8
      from 
        students as ref_0
              right join students as ref_1
                  left join students as ref_2
                  on ((1<>1))
                inner join students as ref_3
                on (ref_1.student_id3 = ref_3.student_id )
              on (ref_3.student_id3 is NULL)
            inner join students3 as ref_4
            on (ref_1.student_id is not NULL)
          left join students as ref_5
              left join students3 as ref_6
              on (ref_6.ttt !=
-- 1382717965
 ref_6.ttt)
            right join students as ref_7
            on (ref_7.student_id3 is NULL)
          on (ref_5.student_id2 *
-- 1867299815
 ref_6.xxxxxxxx)
      where EXISTS (
        select  
            ref_14.student_id as c0, 
            ref_8.xxxxxxxx as c1, 
            ref_4.ttt as c2, 
            (select student_id3 from students)
               as c3
          from 
            students3 as ref_8
                  left join students as ref_9
                  on (ref_6.ttt <
-- 1804854228
 ref_7.student_id2)
                inner join students3 as ref_10
                  right join students3 as ref_11
                  on (((select xxxxxxxx from students3)
                           XOR
-- 2082150100
 ref_4.student_id4) 
                      or ((1<>1)))
                on ((ref_1.student_id3 is NULL) 
                    or (ref_11.xxxxxxxx &
-- 734899758
 ref_9.student_id3))
              inner join students3 as ref_12
                right join students as ref_13
                  left join students as ref_14
                  on (ref_14.student_id &&
-- 1217568547
 ref_4.student_id4)
                on ((1=1))
              on (ref_14.student_id2 <>
-- 2135084701
 ref_6.student_id4)
          where ref_13.student_id2 is NULL)) as subq_0
where subq_0.c6 <
-- 1016835481
 VALUES
-- 1704702779
(
    subq_0.c7)