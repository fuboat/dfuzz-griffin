select  
  subq_1.c5 as c0
from 
  (select  
          subq_0.c1 as c0, 
          subq_0.c0 as c1, 
          72 as c2, 
          subq_0.c1 as c3, 
          (select ttt from students3)
             as c4, 
          14 as c5, 
          subq_0.c0 as c6, 
          subq_0.c0 as c7, 
          47 as c8, 
          (select xxxxxxxx from students3)
             as c9, 
          subq_0.c1 as c10, 
          subq_0.c0 as c11, 
          subq_0.c0 as c12, 
          subq_0.c1 as c13
        from 
          (select  
                ref_0.student_id4 as c0, 
                (select student_id3 from students)
                   as c1
              from 
                students3 as ref_0
              where ref_0.student_id4 |
-- 1445789588
 ref_0.xxxxxxxx) as subq_0
        where EXISTS (
          select  
              subq_0.c1 as c0, 
              ref_1.student_id4 as c1, 
              subq_0.c0 as c2, 
              ref_1.student_id4 as c3, 
              subq_0.c0 as c4, 
              ref_1.ttt as c5, 
              ref_1.ttt as c6, 
              ref_1.ttt as c7, 
              ref_1.xxxxxxxx as c8
            from 
              students3 as ref_1
            where ((1=1)) 
              or ((ref_1.ttt %
-- 1828163859
 ref_1.xxxxxxxx) 
                or ((ref_1.student_id4 >
-- 967474627
 ref_1.student_id4) 
                  or ((1=1)))))) as subq_1
    right join (select  
          ref_3.student_id4 as c0, 
          2 as c1, 
          ref_3.xxxxxxxx as c2, 
          ref_3.ttt as c3, 
          ref_2.ttt as c4
        from 
          students3 as ref_2
            left join students3 as ref_3
            on (ref_2.ttt = ref_3.ttt )
        where (ref_3.xxxxxxxx XOR
-- 1642693763
 ref_2.student_id4) 
          and ((((1=1)) 
              and (ref_2.student_id4 is not NULL)) 
            and (ref_2.ttt >
-- 1903615757
 ref_3.xxxxxxxx))) as subq_2
    on (subq_2.c2 ^
-- 652722754
 subq_2.c3)
where subq_1.c4 %
-- 1508988127
 case when subq_1.c4 /
-- 1577803236
 subq_1.c13 then case when (subq_1.c9 AND
-- 247753121
 VALUES
-- 857209623
(
            subq_2.c4)) 
        or (subq_2.c3 ^
-- 1288634038
 subq_1.c10) then subq_1.c4 else subq_1.c4 end
       else case when (subq_1.c9 AND
-- 247753121
 VALUES
-- 857209623
(
            subq_2.c4)) 
        or (subq_2.c3 ^
-- 1288634038
 subq_1.c10) then subq_1.c4 else subq_1.c4 end
       end
    