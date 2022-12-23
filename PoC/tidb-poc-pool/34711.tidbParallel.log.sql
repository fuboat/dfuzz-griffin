select  
  subq_0.c0 as c0, 
  subq_0.c0 as c1, 
  nullif(subq_0.c0,
    subq_0.c0) as c2, 
  (select student_id2 from students)
     as c3
from 
  (select  
        ref_1.student_id3 as c0
      from 
        students as ref_0
              left join students as ref_1
              on (null &&
-- 1582856128
 (select ttt from students3)
                    )
            right join students3 as ref_2
            on (((ref_1.student_id2 ||
-- 631794669
 ref_2.ttt) 
                  and (((ref_2.ttt <=
-- 958942307
 ref_2.ttt) 
                      or (ref_1.student_id3 <=
-- 1456549611
 ref_0.student_id3)) 
                    and (null >=
-- 2057116473
 ref_2.ttt))) 
                and ((1=1)))
          inner join students3 as ref_3
              left join students3 as ref_4
              on (ref_3.student_id4 = ref_4.student_id4 )
            left join students3 as ref_5
                right join students3 as ref_6
                on (ref_6.student_id4 is NULL)
              inner join students as ref_7
              on (((1<>1)) 
                  and ((1<>1)))
            on (ref_4.ttt = ref_5.ttt )
          on (ref_0.student_id2 = ref_4.student_id4 )
      where VALUES
-- 1961205062
(
          ref_6.student_id4) =
-- 1177787814
 ref_7.student_id3) as subq_0
where EXISTS (
  select  
      coalesce((select student_id4 from students3)
          ,
        subq_1.c4) as c0, 
      subq_1.c2 as c1, 
      subq_1.c2 as c2, 
      70 as c3
    from 
      (select  
            ref_8.xxxxxxxx as c0, 
            ref_8.xxxxxxxx as c1, 
            subq_0.c0 as c2, 
            ref_8.student_id4 as c3, 
            subq_0.c0 as c4
          from 
            students3 as ref_8
          where subq_0.c0 %
-- 2036359196
 subq_0.c0) as subq_1
    where ((subq_1.c0 LIKE
-- 91464932
 subq_1.c2) 
        or (subq_1.c1 !=
-- 1831265917
 subq_1.c4)) 
      or (subq_0.c0 LIKE
-- 1143932915
 (select student_id from students)
          ))