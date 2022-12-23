select  
  ref_3.xxxxxxxx as c0, 
  ref_1.ttt as c1, 
  case when ref_3.student_id4 >
-- 370751884
 subq_0.c0 then case when EXISTS (
        select  
            ref_0.ttt as c0, 
            ref_3.ttt as c1, 
            ref_1.xxxxxxxx as c2, 
            ref_0.ttt as c3, 
            ref_0.ttt as c4, 
            subq_0.c1 as c5, 
            ref_1.xxxxxxxx as c6, 
            ref_3.xxxxxxxx as c7, 
            ref_3.ttt as c8, 
            ref_0.xxxxxxxx as c9
          from 
            students3 as ref_5
          where ref_1.xxxxxxxx AND
-- 996947684
 ref_0.xxxxxxxx) then subq_0.c0 else subq_0.c0 end
       else case when EXISTS (
        select  
            ref_0.ttt as c0, 
            ref_3.ttt as c1, 
            ref_1.xxxxxxxx as c2, 
            ref_0.ttt as c3, 
            ref_0.ttt as c4, 
            subq_0.c1 as c5, 
            ref_1.xxxxxxxx as c6, 
            ref_3.xxxxxxxx as c7, 
            ref_3.ttt as c8, 
            ref_0.xxxxxxxx as c9
          from 
            students3 as ref_5
          where ref_1.xxxxxxxx AND
-- 996947684
 ref_0.xxxxxxxx) then subq_0.c0 else subq_0.c0 end
       end
     as c2, 
  ref_2.ttt as c3, 
  ref_3.xxxxxxxx as c4, 
  (select student_id3 from students)
     as c5, 
  ref_1.xxxxxxxx as c6
from 
  students3 as ref_0
    inner join students3 as ref_1
      inner join students3 as ref_2
        inner join students3 as ref_3
          right join (select  
                ref_4.student_id as c0, 
                ref_4.student_id as c1, 
                ref_4.student_id2 as c2
              from 
                students as ref_4
              where (select ttt from students3)
                   &
-- 466805858
 (select xxxxxxxx from students3)
                  ) as subq_0
          on ((((ref_3.student_id4 <
-- 1673155181
 (select ttt from students3)
                      ) 
                  or (((ref_3.xxxxxxxx |
-- 574027320
 subq_0.c0) 
                      and ((ref_3.xxxxxxxx !=
-- 650376838
 ref_3.xxxxxxxx) 
                        and (((1=1)) 
                          or (ref_3.xxxxxxxx LIKE
-- 1326254146
 (select xxxxxxxx from students3)
                              )))) 
                    and ((select ttt from students3)
                         %
-- 2115393921
 ref_3.ttt))) 
                or (ref_3.ttt is NULL)) 
              or (ref_3.xxxxxxxx &&
-- 1198335280
 ref_3.xxxxxxxx))
        on (subq_0.c2 LIKE
-- 494106348
 subq_0.c2)
      on (((1=1)) 
          or ((((ref_2.student_id4 <
-- 1673155181
 ref_3.ttt) 
                and ((1<>1))) 
              or ((1<>1))) 
            and (ref_2.ttt *
-- 935871402
 ref_2.ttt)))
    on (ref_2.xxxxxxxx LIKE
-- 1519235462
 VALUES
-- 1472745083
(
          subq_0.c2))
where ((ref_2.student_id4 XOR
-- 1022450290
 null) 
    and (ref_2.ttt |
-- 1799906078
 ref_3.xxxxxxxx)) 
  or (43 ^
-- 1538545323
 ref_3.ttt)