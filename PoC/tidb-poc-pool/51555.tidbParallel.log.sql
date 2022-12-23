select  
  subq_0.c2 as c0, 
  subq_0.c0 as c1, 
  subq_0.c0 as c2
from 
  (select  
        ref_4.xxxxxxxx as c0, 
        ref_4.ttt as c1, 
        ref_6.student_id3 as c2
      from 
        students3 as ref_0
              inner join students as ref_1
              on (((1=1)) 
                  and ((ref_0.ttt OR
-- 1139329766
 ref_0.xxxxxxxx) 
                    or (ref_0.xxxxxxxx ^
-- 1861426567
 ref_0.xxxxxxxx)))
            left join students3 as ref_2
                right join students as ref_3
                on (ref_2.student_id4 is NULL)
              right join students3 as ref_4
                inner join students3 as ref_5
                on (ref_4.xxxxxxxx &
-- 317497243
 ref_4.xxxxxxxx)
              on (ref_3.student_id = ref_4.student_id4 )
            on (ref_1.student_id2 is NULL)
          right join students as ref_6
                inner join students3 as ref_7
                on (null LIKE
-- 146867102
 ref_6.student_id3)
              right join students3 as ref_8
              on (ref_8.xxxxxxxx <>
-- 1589409571
 ref_8.ttt)
            inner join students as ref_9
            on (ref_9.student_id >=
-- 1224406045
 ref_8.ttt)
          on ((1<>1))
      where (ref_4.ttt |
-- 1533422750
 ref_3.student_id) 
        or (((ref_3.student_id3 is not NULL) 
            or ((((ref_2.ttt ||
-- 2001571236
 ref_4.ttt) 
                  and (ref_0.xxxxxxxx <>
-- 1281205147
 ref_4.xxxxxxxx)) 
                or (((ref_0.student_id4 is not NULL) 
                    and ((((ref_5.xxxxxxxx AND
-- 1421794919
 ref_0.student_id4) 
                          or (ref_3.student_id3 &&
-- 331053297
 ref_4.ttt)) 
                        or (ref_5.student_id4 &&
-- 331053297
 ref_5.ttt)) 
                      or (ref_7.ttt ||
-- 122384560
 ref_7.xxxxxxxx))) 
                  or (ref_3.student_id2 !=
-- 2138010661
 ref_6.student_id3))) 
              or (ref_0.student_id4 ^
-- 157207535
 ref_7.student_id4))) 
          and (ref_4.ttt *
-- 2054072415
 ref_7.ttt))) as subq_0
where subq_0.c1 >=
-- 978229010
 VALUES
-- 1690475393
(
    subq_0.c1)