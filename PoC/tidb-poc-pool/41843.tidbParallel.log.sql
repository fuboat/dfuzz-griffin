select  
  case when (1=1) then subq_0.c0 else subq_0.c0 end
     as c0
from 
  (select  
        ref_5.student_id4 as c0, 
        ref_0.student_id2 as c1, 
        ref_6.student_id4 as c2
      from 
        students as ref_0
              inner join students3 as ref_1
              on ((1<>1))
            left join students3 as ref_2
                inner join students as ref_3
                on ((1=1))
              left join students as ref_4
              on (ref_2.xxxxxxxx ||
-- 765326717
 ref_3.student_id3)
            on (null <=
-- 559412924
 ref_1.ttt)
          left join students3 as ref_5
            inner join students3 as ref_6
            on (ref_5.ttt AND
-- 767066249
 ref_6.xxxxxxxx)
          on (ref_4.student_id = ref_5.student_id4 )
      where (1=1)) as subq_0
where VALUES
-- 1189852888
(
    subq_0.c1) OR
-- 1411328205
 case when case when EXISTS (
          select  
              subq_0.c2 as c0, 
              subq_0.c2 as c1, 
              subq_0.c0 as c2, 
              ref_7.xxxxxxxx as c3, 
              subq_0.c0 as c4, 
              subq_0.c0 as c5, 
              ref_7.student_id4 as c6, 
              ref_7.student_id4 as c7
            from 
              students3 as ref_7
            where ref_7.student_id4 |
-- 371653516
 ref_7.ttt) then (select xxxxxxxx from students3)
           else (select xxxxxxxx from students3)
           end
         <=
-- 559412924
 coalesce(case when (select ttt from students3)
               =
-- 1555319301
 null then (select ttt from students3)
             else (select ttt from students3)
             end
          ,
        null) then subq_0.c0 else subq_0.c0 end
    