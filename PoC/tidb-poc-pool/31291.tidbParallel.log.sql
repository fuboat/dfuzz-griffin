select  
  53 as c0, 
  case when (subq_0.c1 &&
-- 1972420530
 subq_0.c1) 
      or (subq_0.c6 MOD
-- 1060880415
 subq_0.c6) then subq_1.c1 else subq_1.c1 end
     as c1, 
  24 as c2, 
  ref_2.student_id4 as c3
from 
  (select  
              ref_0.xxxxxxxx as c0, 
              ref_0.student_id4 as c1, 
              ref_0.xxxxxxxx as c2, 
              ref_0.student_id4 as c3, 
              ref_0.xxxxxxxx as c4, 
              (select ttt from students3)
                 as c5, 
              ref_0.ttt as c6
            from 
              students3 as ref_0
            where ((ref_0.ttt *
-- 983430645
 ref_0.student_id4) 
                and (ref_0.ttt AND
-- 1495286920
 ref_0.xxxxxxxx)) 
              and (ref_0.xxxxxxxx >
-- 1585141224
 (select xxxxxxxx from students3)
                  )) as subq_0
        right join students as ref_1
        on (subq_0.c5 XOR
-- 909652518
 subq_0.c6)
      left join students3 as ref_2
      on ((subq_0.c1 %
-- 1914594621
 subq_0.c6) 
          and ((1<>1)))
    inner join (select  
          ref_3.student_id3 as c0, 
          ref_3.student_id3 as c1, 
          ref_3.student_id2 as c2
        from 
          students as ref_3
        where ref_3.student_id2 %
-- 1832491648
 bit_length
-- 1539285745
(
            null)) as subq_1
    on ((((((1=1)) 
              or (((51 is not NULL) 
                  or (ref_2.xxxxxxxx <=
-- 1590058277
 ref_1.student_id)) 
                or ((1=1)))) 
            and (subq_1.c2 &&
-- 1972420530
 ref_1.student_id2)) 
          and (19 /
-- 750020301
 (select xxxxxxxx from students3)
              )) 
        or ((subq_0.c0 >=
-- 1679598490
 ref_1.student_id) 
          or (ref_1.student_id is not NULL)))
where VALUES
-- 902407725
(
    ref_2.ttt) !=
-- 813888411
 ref_2.ttt