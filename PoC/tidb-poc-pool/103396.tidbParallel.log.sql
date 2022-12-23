select  
  ref_13.student_id as c0, 
  ref_3.student_id4 as c1, 
  ref_4.xxxxxxxx as c2, 
  ref_3.ttt as c3, 
  ref_1.student_id as c4, 
  ref_9.student_id3 as c5, 
  case when (ref_8.xxxxxxxx MOD
-- 1665204916
 ref_0.ttt) 
      or (59 <=
-- 1143408282
 null) then MOD
-- 2067936271
(
      coalesce(ref_2.student_id,
        ref_9.student_id3),
      ref_0.xxxxxxxx) else MOD
-- 2067936271
(
      coalesce(ref_2.student_id,
        ref_9.student_id3),
      ref_0.xxxxxxxx) end
     as c6, 
  ref_13.student_id as c7, 
  ref_10.ttt as c8, 
  67 as c9, 
  ref_7.student_id as c10, 
  (select student_id from students)
     as c11, 
  ref_8.ttt as c12
from 
  students3 as ref_0
            left join students as ref_1
            on ((ref_0.xxxxxxxx LIKE
-- 1433102829
 ref_0.ttt) 
                or ((select xxxxxxxx from students3)
                     &&
-- 269455306
 ref_1.student_id2))
          right join students as ref_2
            left join students3 as ref_3
            on (ref_2.student_id2 = ref_3.student_id4 )
          on (ref_0.ttt <=
-- 745425661
 ref_3.ttt)
        right join students3 as ref_4
        on (ref_2.student_id3 &
-- 752392754
 ref_1.student_id3)
      inner join students3 as ref_5
            right join students as ref_6
              left join students as ref_7
              on ((select xxxxxxxx from students3)
                     ||
-- 292423943
 ref_6.student_id2)
            on (ref_6.student_id3 LIKE
-- 402903177
 ref_5.ttt)
          left join students3 as ref_8
                inner join students as ref_9
                on (ref_9.student_id is NULL)
              inner join students3 as ref_10
                inner join students as ref_11
                on (ref_11.student_id3 >=
-- 150517567
 ref_10.xxxxxxxx)
              on ((1=1))
            right join students3 as ref_12
              inner join students as ref_13
              on (ref_13.student_id3 <
-- 740759355
 ref_12.xxxxxxxx)
            on (ref_11.student_id |
-- 29777560
 ref_13.student_id)
          on ((1=1))
        inner join students as ref_14
            inner join students3 as ref_15
            on ((1<>1))
          right join (select  
                ref_16.student_id as c0, 
                ref_16.student_id as c1, 
                ref_16.student_id3 as c2, 
                ref_16.student_id2 as c3, 
                (select student_id from students)
                   as c4, 
                ref_16.student_id as c5, 
                ref_16.student_id2 as c6, 
                ref_16.student_id as c7, 
                ref_16.student_id2 as c8, 
                ref_16.student_id2 as c9
              from 
                students as ref_16
              where (1=1)) as subq_0
          on ((ref_15.ttt %
-- 1059961393
 ref_15.ttt) 
              or (ref_15.xxxxxxxx &
-- 317097467
 ref_15.xxxxxxxx))
        on (ref_13.student_id3 = ref_15.student_id4 )
      on ((ref_7.student_id LIKE
-- 2416949
 subq_0.c1) 
          or ((1=1)))
    inner join (select  
          (select xxxxxxxx from students3)
             as c0, 
          ref_17.student_id3 as c1, 
          ref_17.student_id as c2, 
          ref_17.student_id3 as c3
        from 
          students as ref_17
        where ref_17.student_id %
-- 412776091
 ref_17.student_id) as subq_1
    on ((VALUES
-- 883401305
(
            ref_12.xxxxxxxx) MOD
-- 2016764524
 ref_4.ttt) 
        and (ref_9.student_id is NULL))
where (ref_3.xxxxxxxx XOR
-- 553160358
 (select ttt from students3)
      ) 
  or (subq_1.c1 ||
-- 107734713
 ref_12.ttt)