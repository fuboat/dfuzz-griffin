select  
  ref_8.xxxxxxxx as c0
from 
  (select  
          ref_3.ttt as c0, 
          ref_1.student_id2 as c1, 
          ref_3.ttt as c2, 
          ref_2.xxxxxxxx as c3, 
          ref_3.student_id4 as c4
        from 
          students3 as ref_0
                right join students as ref_1
                on ((select student_id from students)
                       !=
-- 783368690
 ref_0.ttt)
              right join students3 as ref_2
              on (ref_0.ttt >
-- 1371499336
 ref_0.xxxxxxxx)
            left join students3 as ref_3
            on (ref_1.student_id MOD
-- 1186631626
 ref_2.ttt)
        where (1=1)) as subq_0
    inner join students3 as ref_4
      inner join students as ref_5
            inner join students3 as ref_6
            on ((ref_6.ttt >
-- 846942590
 ref_5.student_id2) 
                and ((ref_6.xxxxxxxx <=
-- 404158660
 ref_6.xxxxxxxx) 
                  or (ref_6.xxxxxxxx =
-- 1896306640
 ref_6.xxxxxxxx)))
          right join students as ref_7
              right join students3 as ref_8
                left join students as ref_9
                on (ref_8.xxxxxxxx LIKE
-- 733053144
 ref_8.ttt)
              on (42 is not NULL)
            left join students as ref_10
            on ((ref_8.ttt is not NULL) 
                and ((((ref_8.ttt /
-- 1476153275
 ref_9.student_id2) 
                      and (ref_8.ttt <=
-- 1569229320
 ref_10.student_id2)) 
                    and ((1=1))) 
                  or (ref_8.student_id4 *
-- 1231192379
 ref_9.student_id)))
          on (ref_5.student_id2 = ref_10.student_id )
        inner join students as ref_11
          inner join students as ref_12
          on ((((1=1)) 
                and (ref_12.student_id3 is not NULL)) 
              and (ref_11.student_id2 is not NULL))
        on (ref_12.student_id2 &
-- 1780695788
 ref_6.ttt)
      on (ref_8.ttt MOD
-- 1989806367
 ref_8.xxxxxxxx)
    on (ref_8.xxxxxxxx MOD
-- 1297893529
 case when (null |
-- 1319041805
 subq_0.c2) 
            and (((1<>1)) 
              or (ref_7.student_id ||
-- 1615935710
 ref_6.xxxxxxxx)) then ref_11.student_id3 else ref_11.student_id3 end
          )
where (ref_6.xxxxxxxx >=
-- 1750003033
 subq_0.c3) 
  or ((ref_6.ttt >
-- 1197352298
 null) 
    and ((ref_5.student_id3 OR
-- 1051858969
 ref_8.ttt) 
      and (VALUES
-- 1942739003
(
          ref_8.xxxxxxxx) LIKE
-- 1812282134
 subq_0.c2)))