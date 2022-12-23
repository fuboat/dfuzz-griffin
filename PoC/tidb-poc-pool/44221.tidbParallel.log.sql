select  
  ref_6.xxxxxxxx as c0, 
  case when ref_12.ttt is NULL then subq_0.c0 else subq_0.c0 end
     as c1, 
  (select ttt from students3)
     as c2
from 
  (select  
          ref_1.ttt as c0, 
          ref_4.student_id4 as c1
        from 
          students as ref_0
            inner join students3 as ref_1
                left join students as ref_2
                  left join students3 as ref_3
                  on (ref_2.student_id2 &
-- 1972983087
 ref_3.xxxxxxxx)
                on (ref_1.xxxxxxxx =
-- 2009076908
 ref_3.xxxxxxxx)
              inner join students3 as ref_4
              on (ref_4.student_id4 is NULL)
            on (ref_4.xxxxxxxx AND
-- 1554551236
 ref_1.xxxxxxxx)
        where ref_4.ttt =
-- 1217906454
 ref_3.xxxxxxxx) as subq_0
    right join students as ref_5
          left join students3 as ref_6
          on ((ref_6.xxxxxxxx <>
-- 1991439051
 ref_6.xxxxxxxx) 
              or (((1=1)) 
                and ((1=1))))
        right join students3 as ref_7
          inner join students as ref_8
            left join students as ref_9
                inner join students3 as ref_10
                on (ref_9.student_id ||
-- 193394170
 ref_9.student_id)
              right join students as ref_11
              on (ref_9.student_id = ref_11.student_id )
            on (ref_11.student_id2 >
-- 266658472
 ref_10.ttt)
          on ((ref_7.ttt |
-- 1369529120
 ref_11.student_id3) 
              or (((ref_10.ttt >
-- 2052481215
 (select xxxxxxxx from students3)
                      ) 
                  and (ref_9.student_id2 is not NULL)) 
                and (null MOD
-- 788020566
 ref_7.xxxxxxxx)))
        on (ref_10.xxxxxxxx &
-- 1246799426
 ref_6.student_id4)
      left join students3 as ref_12
        inner join students3 as ref_13
        on ((1<>1))
      on (ref_10.xxxxxxxx is not NULL)
    on (ref_9.student_id2 XOR
-- 359435046
 ref_5.student_id)
where (ref_12.xxxxxxxx ||
-- 1611725505
 ref_13.xxxxxxxx) 
  and ((ref_5.student_id3 XOR
-- 359435046
 ref_5.student_id2) 
    and (VALUES
-- 950470273
(
        ref_6.ttt) =
-- 1628970823
 ref_13.xxxxxxxx))