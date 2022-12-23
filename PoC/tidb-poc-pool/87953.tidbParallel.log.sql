select  
  subq_0.c0 as c0, 
  subq_0.c1 as c1, 
  (select student_id4 from students3)
     as c2, 
  subq_0.c0 as c3, 
  subq_0.c1 as c4, 
  39 as c5, 
  subq_0.c0 as c6, 
  subq_0.c0 as c7, 
  subq_0.c1 as c8
from 
  (select  
        ref_0.ttt as c0, 
        ref_1.student_id3 as c1, 
        case when ((((((select xxxxxxxx from students3)
                         is not NULL) 
                    or (((1=1)) 
                      and (ref_3.student_id is not NULL))) 
                  and (ref_2.xxxxxxxx OR
-- 38267737
 ref_2.ttt)) 
                and (EXISTS (
                  select  
                      ref_1.student_id3 as c0, 
                      ref_0.xxxxxxxx as c1, 
                      ref_2.student_id4 as c2, 
                      ref_0.student_id4 as c3, 
                      ref_3.student_id as c4
                    from 
                      students3 as ref_5
                    where ref_2.student_id4 &
-- 414930983
 ref_0.xxxxxxxx))) 
              or ((ref_2.ttt =
-- 1406067367
 (select student_id from students)
                    ) 
                or (((1=1)) 
                  and ((1<>1))))) 
            and (ref_2.ttt /
-- 1780391104
 ref_1.student_id) then ascii
-- 746779037
(
            ref_0.ttt) else ascii
-- 746779037
(
            ref_0.ttt) end
           as c2
      from 
        students3 as ref_0
            right join students as ref_1
            on (ref_0.student_id4 = ref_1.student_id )
          inner join students3 as ref_2
              left join students as ref_3
              on (ref_2.student_id4 = ref_3.student_id )
            left join students as ref_4
            on (ref_3.student_id3 is not NULL)
          on ((68 !=
-- 388568830
 ref_0.ttt) 
              and (ref_2.xxxxxxxx XOR
-- 511574682
 ref_3.student_id3))
      where ref_0.xxxxxxxx =
-- 489095609
 VALUES
-- 734727551
(
          ref_2.xxxxxxxx)) as subq_0
where subq_0.c2 is not NULL