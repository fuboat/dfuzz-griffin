select  
  ref_5.xxxxxxxx as c0, 
  subq_0.c9 as c1, 
  ref_5.ttt as c2, 
  case when ref_5.xxxxxxxx >=
-- 1034941247
 48 then subq_1.c1 else subq_1.c1 end
     as c3, 
  79 as c4, 
  subq_1.c1 as c5, 
  subq_0.c1 as c6, 
  subq_3.c4 as c7, 
  66 as c8, 
  subq_1.c3 as c9, 
  LCASE
-- 583202274
(
    case when (subq_3.c1 is not NULL) 
        or ((null |
-- 840098998
 subq_2.c4) 
          and (37 >=
-- 1066926180
 subq_0.c9)) then subq_2.c2 else subq_2.c2 end
      ) as c10, 
  subq_2.c1 as c11, 
  case when subq_0.c7 >
-- 1319146885
 subq_0.c3 then (select xxxxxxxx from students3)
       else (select xxxxxxxx from students3)
       end
     as c12, 
  subq_1.c1 as c13, 
  nullif((select student_id2 from students)
      ,
    subq_1.c0) as c14, 
  84 as c15, 
  subq_0.c7 as c16
from 
  (select  
            ref_1.student_id as c0, 
            ref_0.ttt as c1, 
            ref_1.student_id2 as c2, 
            ref_1.student_id2 as c3, 
            ref_1.student_id as c4, 
            ref_0.student_id4 as c5, 
            ref_0.ttt as c6, 
            ref_0.student_id4 as c7, 
            ref_0.student_id4 as c8, 
            ref_0.ttt as c9
          from 
            students3 as ref_0
              inner join students as ref_1
              on (ref_1.student_id3 is NULL)
          where ref_1.student_id2 =
-- 1120090736
 (select ttt from students3)
              ) as subq_0
      inner join (select  
              ref_2.student_id3 as c0, 
              ref_3.student_id2 as c1, 
              ref_2.student_id2 as c2, 
              ref_2.student_id as c3
            from 
              students as ref_2
                left join students as ref_3
                on ((1<>1))
            where ref_3.student_id &
-- 695630512
 (select student_id from students)
                ) as subq_1
        left join (select  
                ref_4.student_id4 as c0, 
                ref_4.student_id4 as c1, 
                ref_4.ttt as c2, 
                ref_4.student_id4 as c3, 
                ref_4.ttt as c4, 
                ref_4.xxxxxxxx as c5, 
                ref_4.student_id4 as c6, 
                ref_4.xxxxxxxx as c7, 
                ref_4.xxxxxxxx as c8
              from 
                students3 as ref_4
              where ref_4.student_id4 !=
-- 1042137798
 ref_4.xxxxxxxx) as subq_2
          inner join students3 as ref_5
          on (((ref_5.xxxxxxxx AND
-- 1714066612
 subq_2.c7) 
                or (subq_2.c1 %
-- 335743980
 null)) 
              and (subq_2.c5 /
-- 788669585
 ref_5.xxxxxxxx))
        on (subq_1.c1 /
-- 841548634
 subq_2.c2)
      on (75 is not NULL)
    right join (select  
          ref_6.xxxxxxxx as c0, 
          ref_6.student_id4 as c1, 
          ref_6.student_id4 as c2, 
          nullif(ref_6.student_id4,
            ref_6.student_id4) as c3, 
          ref_6.xxxxxxxx as c4, 
          ref_6.student_id4 as c5
        from 
          students3 as ref_6
        where ref_6.student_id4 >=
-- 1949704895
 ref_6.xxxxxxxx) as subq_3
    on ((subq_0.c0 &&
-- 1164089636
 subq_0.c1) 
        and (subq_0.c9 =
-- 2138061273
 subq_0.c5))
where VALUES
-- 1689977674
(
    subq_0.c1) XOR
-- 2103995154
 subq_2.c7