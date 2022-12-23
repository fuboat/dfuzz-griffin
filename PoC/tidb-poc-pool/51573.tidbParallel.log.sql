select  
  33 as c0, 
  subq_1.c0 as c1
from 
  (select  
        subq_0.c3 as c0, 
        subq_0.c3 as c1, 
        ref_0.student_id4 as c2
      from 
        students3 as ref_0
          right join (select  
                ref_1.student_id as c0, 
                ref_1.student_id as c1, 
                ref_1.student_id2 as c2, 
                ref_1.student_id3 as c3, 
                ref_1.student_id3 as c4, 
                ref_1.student_id as c5
              from 
                students as ref_1
              where (select ttt from students3)
                   *
-- 1618240642
 null) as subq_0
          on (ref_0.xxxxxxxx ^
-- 243678075
 ref_0.xxxxxxxx)
      where ((((ref_0.xxxxxxxx %
-- 1199709539
 ref_0.xxxxxxxx) 
              and ((EXISTS (
                  select  
                      72 as c0, 
                      subq_0.c3 as c1, 
                      ref_0.ttt as c2, 
                      ref_0.student_id4 as c3, 
                      (select student_id4 from students3)
                         as c4, 
                      ref_2.student_id3 as c5, 
                      ref_0.student_id4 as c6, 
                      subq_0.c3 as c7, 
                      (select student_id2 from students)
                         as c8, 
                      ref_2.student_id3 as c9
                    from 
                      students as ref_2
                    where ref_0.xxxxxxxx <
-- 785915741
 ref_0.ttt)) 
                and ((ref_0.xxxxxxxx &
-- 807869899
 subq_0.c0) 
                  or ((1=1))))) 
            and ((1=1))) 
          or ((select student_id from students)
               /
-- 1849557795
 null)) 
        and ((select xxxxxxxx from students3)
             !=
-- 469283917
 ref_0.ttt)) as subq_1
where EXISTS (
  select  
      ref_5.ttt as c0, 
      ref_3.student_id as c1, 
      ref_5.ttt as c2, 
      ref_4.xxxxxxxx as c3, 
      81 as c4, 
      ref_5.xxxxxxxx as c5, 
      case when subq_1.c2 <=
-- 157840563
 ref_5.student_id4 then ref_4.xxxxxxxx else ref_4.xxxxxxxx end
         as c6, 
      ref_6.student_id2 as c7, 
      ref_6.student_id as c8
    from 
      students as ref_3
        right join students3 as ref_4
            inner join students3 as ref_5
            on ((1<>1))
          inner join students as ref_6
          on (subq_1.c1 <
-- 880210192
 null)
        on (ref_3.student_id3 = ref_6.student_id )
    where (((ref_4.student_id4 <
-- 2002144529
 ref_4.student_id4) 
          and (ref_6.student_id3 <
-- 880210192
 ref_4.ttt)) 
        or ((ref_3.student_id2 LIKE
-- 1842734373
 ref_4.ttt) 
          or (ref_5.xxxxxxxx MOD
-- 1682613748
 (select student_id4 from students3)
              ))) 
      or (ref_6.student_id >
-- 1524000681
 VALUES
-- 1976594918
(
          ref_4.xxxxxxxx)))