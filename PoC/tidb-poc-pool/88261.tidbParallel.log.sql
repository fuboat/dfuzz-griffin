select  
  subq_0.c3 as c0, 
  subq_0.c1 as c1, 
  subq_0.c3 as c2
from 
  (select  
        ref_4.xxxxxxxx as c0, 
        ref_3.xxxxxxxx as c1, 
        ref_2.student_id2 as c2, 
        ref_8.student_id3 as c3, 
        ref_8.student_id as c4
      from 
        students3 as ref_0
            left join students as ref_1
            on (ref_0.xxxxxxxx |
-- 1765524865
 null)
          inner join students as ref_2
              inner join students3 as ref_3
                  left join students3 as ref_4
                  on ((1<>1))
                inner join students3 as ref_5
                on (ref_4.student_id4 = ref_5.student_id4 )
              on ((select xxxxxxxx from students3)
                     <=
-- 1439646991
 ref_3.xxxxxxxx)
            left join students3 as ref_6
              inner join students as ref_7
                inner join students as ref_8
                on (ref_7.student_id2 >=
-- 1803703534
 null)
              on ((1<>1))
            on ((1<>1))
          on (ref_4.xxxxxxxx =
-- 840764704
 ref_8.student_id3)
      where ref_7.student_id2 LIKE
-- 254712913
 VALUES
-- 1718740855
(
          ref_0.student_id4)) as subq_0
where subq_0.c1 >
-- 37100227
 case when subq_0.c3 is not NULL then nullif((select ttt from students3)
        ,
      (select ttt from students3)
        ) else nullif((select ttt from students3)
        ,
      (select ttt from students3)
        ) end
    