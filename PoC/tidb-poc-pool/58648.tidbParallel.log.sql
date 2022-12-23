select  
  ref_2.student_id as c0, 
  ref_2.student_id3 as c1, 
  ref_1.student_id2 as c2, 
  ref_2.student_id as c3, 
  (select ttt from students3)
     as c4, 
  ref_1.student_id2 as c5, 
  case when EXISTS (
      select  
          ref_7.student_id3 as c0, 
          ref_0.student_id2 as c1
        from 
          students3 as ref_3
                right join students as ref_4
                  inner join students as ref_5
                  on (((1<>1)) 
                      and ((1<>1)))
                on (ref_3.xxxxxxxx %
-- 1394755390
 ref_3.ttt)
              right join students3 as ref_6
              on (ref_1.student_id is not NULL)
            inner join students as ref_7
              left join students3 as ref_8
              on (((1=1)) 
                  or ((ref_8.ttt ^
-- 1287865966
 ref_1.student_id) 
                    and (ref_1.student_id &
-- 478003884
 (select xxxxxxxx from students3)
                        )))
            on (ref_6.student_id4 is NULL)
        where EXISTS (
          select  
              (select student_id3 from students)
                 as c0, 
              (select student_id from students)
                 as c1, 
              ref_1.student_id as c2
            from 
              students as ref_9
            where ref_0.student_id is not NULL)) then ref_1.student_id3 else ref_1.student_id3 end
     as c6, 
  ref_2.student_id as c7, 
  ref_1.student_id2 as c8
from 
  students as ref_0
      left join students as ref_1
      on (ref_0.student_id3 = ref_1.student_id )
    inner join students as ref_2
    on (ref_1.student_id2 is NULL)
where ref_1.student_id2 XOR
-- 612817599
 SUBTIME
-- 1257429053
(
    VALUES
-- 2057370793
(
      ref_0.student_id3),
    case when (select student_id from students)
           ||
-- 251969740
 (select ttt from students3)
           then (select xxxxxxxx from students3)
         else (select xxxxxxxx from students3)
         end
      )