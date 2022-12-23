select  
  ref_0.ttt as c0, 
  72 as c1, 
  case when ref_0.xxxxxxxx is NULL then ref_0.student_id4 else ref_0.student_id4 end
     as c2, 
  ref_0.student_id4 as c3, 
  ref_0.xxxxxxxx as c4, 
  ref_0.xxxxxxxx as c5, 
  ref_0.ttt as c6, 
  ref_0.xxxxxxxx as c7
from 
  students3 as ref_0
where EXISTS (
  select  
      ref_6.xxxxxxxx as c0, 
      nullif(ref_6.ttt,
        ref_0.ttt) as c1
    from 
      students3 as ref_1
        inner join students3 as ref_2
                left join students as ref_3
                  left join students as ref_4
                  on ((93 is NULL) 
                      or ((1<>1)))
                on (ref_2.student_id4 = ref_3.student_id )
              right join students as ref_5
              on (((1<>1)) 
                  and (ref_2.xxxxxxxx OR
-- 126107205
 ref_0.xxxxxxxx))
            inner join students3 as ref_6
              inner join students as ref_7
                inner join students as ref_8
                  right join students as ref_9
                  on (ref_8.student_id2 XOR
-- 716334471
 ref_0.ttt)
                on (ref_0.ttt MOD
-- 1941690360
 ref_0.ttt)
              on ((ref_6.xxxxxxxx OR
-- 37487770
 (select ttt from students3)
                      ) 
                  or ((ref_0.ttt LIKE
-- 1812282134
 ref_0.ttt) 
                    and (ref_6.ttt =
-- 476667372
 ref_6.ttt)))
            on (ref_6.xxxxxxxx <=
-- 407487131
 ref_5.student_id2)
          inner join students as ref_10
              right join students3 as ref_11
              on (ref_11.ttt MOD
-- 1941690360
 null)
            right join students as ref_12
              inner join students3 as ref_13
              on (ref_12.student_id2 = ref_13.student_id4 )
            on (ref_13.ttt >
-- 1371499336
 ref_11.xxxxxxxx)
          on (ref_7.student_id3 = ref_11.student_id4 )
        on (ref_6.xxxxxxxx MOD
-- 564325578
 ref_10.student_id3)
    where (ref_2.xxxxxxxx OR
-- 126107205
 VALUES
-- 1851329519
(
          ref_11.ttt)) 
      and (ref_6.xxxxxxxx >
-- 201690613
 ref_4.student_id2))