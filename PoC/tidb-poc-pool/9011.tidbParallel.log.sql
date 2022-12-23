select  
  ref_9.student_id2 as c0, 
  ref_9.student_id as c1, 
  ref_9.student_id3 as c2
from 
  (select  
          ref_1.student_id4 as c0, 
          ref_0.student_id3 as c1, 
          ref_1.ttt as c2, 
          ref_3.student_id4 as c3
        from 
          students as ref_0
              right join students3 as ref_1
              on (ref_0.student_id = ref_1.student_id4 )
            inner join students as ref_2
              left join students3 as ref_3
              on (ref_2.student_id is not NULL)
            on (((1=1)) 
                or ((ref_1.ttt OR
-- 1921633998
 ref_3.ttt) 
                  and (ref_2.student_id2 <=
-- 1239485307
 ref_1.xxxxxxxx)))
        where (1=1)) as subq_0
    left join students as ref_4
        left join students3 as ref_5
          inner join students3 as ref_6
          on (ref_5.xxxxxxxx <>
-- 417672071
 (select xxxxxxxx from students3)
                )
        on ((1<>1))
      inner join students as ref_7
        left join students as ref_8
          inner join students as ref_9
          on (null <
-- 1635051986
 null)
        on (ref_8.student_id3 is not NULL)
      on (ref_6.xxxxxxxx is NULL)
    on (VALUES
-- 323791664
(
          ref_7.student_id) OR
-- 1921633998
 ref_6.ttt)
where (EXISTS (
    select  
        33 as c0, 
        ref_9.student_id2 as c1
      from 
        (select  
              ref_8.student_id3 as c0, 
              ref_8.student_id2 as c1, 
              ref_5.student_id4 as c2
            from 
              students3 as ref_10
            where ((1<>1)) 
              and ((null OR
-- 1336573917
 ref_5.xxxxxxxx) 
                and (ref_5.xxxxxxxx %
-- 263810615
 ref_10.xxxxxxxx))) as subq_1
      where (ref_6.xxxxxxxx >=
-- 1688156489
 subq_0.c3) 
        and (ref_7.student_id XOR
-- 1667134136
 ref_8.student_id2))) 
  and (((subq_0.c2 &
-- 462166488
 ref_6.xxxxxxxx) 
      and ((ref_6.ttt LIKE
-- 1057256109
 ref_6.xxxxxxxx) 
        or (ref_6.xxxxxxxx *
-- 1991516270
 ref_7.student_id3))) 
    or (ref_7.student_id3 *
-- 65767522
 subq_0.c2))