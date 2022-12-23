select  
  ref_0.student_id2 as c0, 
  subq_2.c7 as c1, 
  case when LOCATE
-- 1665676898
(
        case when subq_2.c16 LIKE
-- 777720504
 subq_0.c13 then subq_0.c13 else subq_0.c13 end
          ,
        subq_0.c2) >=
-- 1676902021
 subq_0.c5 then ref_1.student_id3 else ref_1.student_id3 end
     as c2, 
  subq_2.c0 as c3, 
  subq_2.c8 as c4, 
  ref_1.student_id3 as c5
from 
  students as ref_0
      inner join students as ref_1
        inner join (select  
              ref_2.ttt as c0, 
              ref_2.student_id4 as c1, 
              ref_2.ttt as c2, 
              ref_2.ttt as c3, 
              ref_2.xxxxxxxx as c4, 
              ref_2.xxxxxxxx as c5, 
              ref_2.student_id4 as c6, 
              ref_2.student_id4 as c7, 
              52 as c8, 
              ref_2.student_id4 as c9, 
              ref_2.student_id4 as c10, 
              ref_2.student_id4 as c11, 
              ref_2.student_id4 as c12, 
              ref_2.ttt as c13
            from 
              students3 as ref_2
            where ref_2.xxxxxxxx XOR
-- 1943003493
 ref_2.xxxxxxxx) as subq_0
        on (ref_1.student_id2 = subq_0.c1 )
      on (subq_0.c2 XOR
-- 126107205
 subq_0.c8)
    left join (select  
          subq_1.c0 as c0, 
          subq_1.c4 as c1, 
          subq_1.c0 as c2, 
          subq_1.c1 as c3, 
          subq_1.c8 as c4, 
          subq_1.c4 as c5, 
          subq_1.c5 as c6, 
          subq_1.c7 as c7, 
          subq_1.c6 as c8, 
          subq_1.c5 as c9, 
          subq_1.c4 as c10, 
          nullif(subq_1.c2,
            subq_1.c5) as c11, 
          subq_1.c7 as c12, 
          subq_1.c4 as c13, 
          subq_1.c2 as c14, 
          subq_1.c1 as c15, 
          subq_1.c1 as c16, 
          40 as c17, 
          subq_1.c7 as c18
        from 
          (select  
                ref_4.student_id3 as c0, 
                (select student_id2 from students)
                   as c1, 
                ref_3.student_id3 as c2, 
                ref_3.student_id3 as c3, 
                ref_4.student_id2 as c4, 
                ref_4.student_id2 as c5, 
                ref_4.student_id2 as c6, 
                ref_3.student_id2 as c7, 
                ref_3.student_id as c8
              from 
                students as ref_3
                  left join students as ref_4
                  on (ref_3.student_id = ref_4.student_id )
              where null *
-- 2142757034
 ref_3.student_id) as subq_1
        where EXISTS (
          select  
              subq_1.c5 as c0, 
              subq_1.c5 as c1, 
              subq_1.c5 as c2
            from 
              students3 as ref_5
                left join students3 as ref_6
                on (((1<>1)) 
                    or ((1<>1)))
            where ref_5.xxxxxxxx LIKE
-- 1407392292
 subq_1.c1)) as subq_2
    on (ref_0.student_id2 = subq_2.c0 )
where subq_2.c18 OR
-- 1156541312
 VALUES
-- 336428585
(
    ref_1.student_id3)