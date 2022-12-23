select  
  subq_0.c0 as c0, 
  subq_1.c0 as c1, 
  subq_1.c5 as c2, 
  ref_5.student_id as c3, 
  subq_0.c0 as c4, 
  63 as c5, 
  ref_5.student_id3 as c6
from 
  (select  
            ref_0.student_id4 as c0
          from 
            students3 as ref_0
                right join students3 as ref_1
                  right join students3 as ref_2
                  on ((select ttt from students3)
                         MOD
-- 967803346
 ref_1.ttt)
                on (ref_0.student_id4 = ref_1.student_id4 )
              left join students as ref_3
                left join students3 as ref_4
                on ((ref_4.ttt ^
-- 1545073913
 ref_3.student_id) 
                    or (ref_3.student_id ||
-- 2015142536
 ref_4.ttt))
              on ((((1<>1)) 
                    and (ref_0.ttt MOD
-- 967803346
 ref_1.ttt)) 
                  or ((ref_4.ttt <
-- 1137363926
 ref_1.ttt) 
                    and (ref_4.ttt &&
-- 1147527678
 ref_3.student_id3)))
          where ref_1.student_id4 <
-- 1720307456
 ref_0.student_id4) as subq_0
      inner join students as ref_5
      on (subq_0.c0 = ref_5.student_id )
    left join (select  
          ref_6.ttt as c0, 
          ref_6.xxxxxxxx as c1, 
          ref_6.xxxxxxxx as c2, 
          (select xxxxxxxx from students3)
             as c3, 
          ref_6.ttt as c4, 
          ref_6.xxxxxxxx as c5, 
          ref_6.ttt as c6, 
          ref_6.ttt as c7, 
          ref_6.student_id4 as c8, 
          71 as c9, 
          MOD
-- 302149743
(
            ref_6.xxxxxxxx,
            ref_6.student_id4) as c10, 
          ref_6.student_id4 as c11, 
          ref_6.xxxxxxxx as c12, 
          ref_6.student_id4 as c13, 
          ref_6.xxxxxxxx as c14, 
          ref_6.ttt as c15, 
          ref_6.xxxxxxxx as c16, 
          (select xxxxxxxx from students3)
             as c17, 
          ref_6.ttt as c18, 
          ref_6.student_id4 as c19, 
          ref_6.student_id4 as c20
        from 
          students3 as ref_6
        where (EXISTS (
            select  
                (select student_id4 from students3)
                   as c0, 
                ref_6.ttt as c1, 
                ref_6.xxxxxxxx as c2, 
                ref_6.xxxxxxxx as c3
              from 
                students as ref_7
              where ref_6.student_id4 MOD
-- 932074308
 ref_7.student_id2)) 
          or (((1<>1)) 
            or (ref_6.student_id4 >
-- 2004850422
 ref_6.ttt))) as subq_1
    on (subq_1.c16 LIKE
-- 872800250
 subq_1.c13)
where coalesce(VALUES
-- 1519698131
(
      subq_1.c15),
    BIN_TO_UUID
-- 17362762
(
      subq_1.c12)) MOD
-- 822335302
 subq_1.c2