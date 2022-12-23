select  
  ref_2.student_id as c0, 
  case when ref_5.student_id is not NULL then case when (ref_4.ttt *
-- 1631518149
 ref_1.xxxxxxxx) 
        or (ref_5.student_id3 <=
-- 201305624
 ref_4.xxxxxxxx) then ref_5.student_id2 else ref_5.student_id2 end
       else case when (ref_4.ttt *
-- 1631518149
 ref_1.xxxxxxxx) 
        or (ref_5.student_id3 <=
-- 201305624
 ref_4.xxxxxxxx) then ref_5.student_id2 else ref_5.student_id2 end
       end
     as c1, 
  ref_0.student_id as c2, 
  ref_4.student_id4 as c3
from 
  students as ref_0
    inner join students3 as ref_1
      right join students as ref_2
          inner join students as ref_3
          on (ref_2.student_id2 is not NULL)
        right join students3 as ref_4
          inner join students as ref_5
          on (ref_4.student_id4 = ref_5.student_id )
        on (36 %
-- 137806862
 ref_4.xxxxxxxx)
      on (ref_4.xxxxxxxx /
-- 352118606
 ref_5.student_id2)
    on ((ref_3.student_id2 is NULL) 
        or ((ref_1.ttt LIKE
-- 1328104339
 (select xxxxxxxx from students3)
              ) 
          and (ref_4.ttt |
-- 2073785404
 ref_5.student_id)))
where ((EXISTS (
      select  
          ref_5.student_id3 as c0
        from 
          students3 as ref_6
        where ref_4.ttt |
-- 962033002
 (select ttt from students3)
            )) 
    and (ref_4.ttt OR
-- 885799631
 ref_1.xxxxxxxx)) 
  and (ref_1.ttt XOR
-- 478034945
 VALUES
-- 63056055
(
      ref_1.ttt))