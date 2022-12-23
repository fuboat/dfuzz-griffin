select  
  case when (select student_id4 from students3)
         &&
-- 863351323
 ref_3.xxxxxxxx then ref_3.student_id4 else ref_3.student_id4 end
     as c0
from 
  students as ref_0
        right join (select  
              ref_1.student_id as c0, 
              ref_1.student_id3 as c1, 
              ref_1.student_id3 as c2, 
              ref_1.student_id2 as c3, 
              ref_1.student_id2 as c4, 
              ref_1.student_id3 as c5, 
              ref_1.student_id3 as c6
            from 
              students as ref_1
            where ref_1.student_id3 is not NULL) as subq_0
        on (null &&
-- 140497762
 null)
      inner join students3 as ref_2
        right join students3 as ref_3
          left join students as ref_4
          on (ref_3.ttt is not NULL)
        on (ref_2.student_id4 = ref_3.student_id4 )
      on (ref_0.student_id2 = ref_2.student_id4 )
    right join (select  
          ref_6.student_id3 as c0, 
          ref_6.student_id3 as c1, 
          case when ((select ttt from students3)
                   <>
-- 354092234
 ref_5.student_id2) 
              or (null <
-- 914576914
 ref_5.student_id2) then ref_6.student_id3 else ref_6.student_id3 end
             as c2
        from 
          students as ref_5
            inner join students as ref_6
            on (ref_5.student_id3 = ref_6.student_id )
        where (ref_6.student_id2 =
-- 270683403
 (select xxxxxxxx from students3)
              ) 
          and (ref_6.student_id2 is NULL)) as subq_1
    on (ref_3.ttt is not NULL)
where VALUES
-- 1569856258
(
    ref_2.ttt) ^
-- 1022450290
 ref_3.ttt