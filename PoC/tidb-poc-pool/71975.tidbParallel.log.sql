select  
  ref_4.xxxxxxxx as c0, 
  (select student_id3 from students)
     as c1, 
  ref_1.student_id as c2, 
  ref_12.student_id as c3
from 
  students3 as ref_0
      inner join students as ref_1
          inner join students as ref_2
            inner join students as ref_3
              inner join students3 as ref_4
              on (ref_3.student_id2 is NULL)
            on ((1<>1))
          on (ref_4.xxxxxxxx =
-- 1855536242
 ref_1.student_id2)
        inner join (select  
              ref_5.student_id4 as c0
            from 
              students3 as ref_5
            where ref_5.ttt &&
-- 1077829877
 ref_5.xxxxxxxx) as subq_0
        on ((1=1))
      on (ref_0.ttt <=
-- 431212037
 ref_1.student_id)
    right join students as ref_6
                left join students3 as ref_7
                  inner join students3 as ref_8
                  on (((ref_7.ttt %
-- 2093428923
 ref_7.ttt) 
                        or (ref_7.ttt ||
-- 87184889
 ref_7.student_id4)) 
                      and ((((ref_7.student_id4 >
-- 1006738678
 ref_8.ttt) 
                            and (ref_7.ttt <=
-- 1959367596
 ref_7.xxxxxxxx)) 
                          or (ref_8.xxxxxxxx >
-- 346890982
 ref_7.xxxxxxxx)) 
                        and (ref_8.ttt <=
-- 431212037
 (select student_id from students)
                            )))
                on (ref_7.student_id4 is not NULL)
              inner join students as ref_9
              on (ref_9.student_id is not NULL)
            inner join students3 as ref_10
            on (ref_8.ttt = ref_10.ttt )
          right join students3 as ref_11
            inner join students as ref_12
            on ((1=1))
          on ((1<>1))
        inner join students3 as ref_13
        on (ref_11.student_id4 = ref_13.student_id4 )
      right join students3 as ref_14
        inner join students3 as ref_15
        on (ref_14.xxxxxxxx &&
-- 1470490118
 ref_15.xxxxxxxx)
      on ((ref_13.xxxxxxxx =
-- 1177787814
 ref_11.ttt) 
          or ((1=1)))
    on (null !=
-- 1576195195
 ref_14.xxxxxxxx)
where case when (select xxxxxxxx from students3)
         MOD
-- 1772054180
 ref_11.xxxxxxxx then ref_6.student_id2 else ref_6.student_id2 end
     OR
-- 1711670882
 VALUES
-- 2084261667
(
    ref_13.xxxxxxxx)