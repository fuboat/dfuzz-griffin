select  
  subq_0.c7 as c0, 
  case when case when ref_0.student_id4 ||
-- 529331044
 ref_0.student_id4 then (select ttt from students3)
           else (select ttt from students3)
           end
         <
-- 426714464
 42 then ref_0.ttt else ref_0.ttt end
     as c1, 
  subq_0.c8 as c2, 
  subq_0.c0 as c3, 
  subq_0.c6 as c4, 
  subq_0.c7 as c5, 
  ref_0.xxxxxxxx as c6, 
  subq_0.c4 as c7, 
  cos
-- 1854900373
(
    subq_0.c0) as c8
from 
  students3 as ref_0
    left join (select  
          ref_2.student_id2 as c0, 
          ref_1.ttt as c1, 
          ref_3.student_id4 as c2, 
          ref_3.xxxxxxxx as c3, 
          ref_1.ttt as c4, 
          ref_2.student_id3 as c5, 
          ref_3.ttt as c6, 
          ref_1.ttt as c7, 
          ref_1.ttt as c8
        from 
          students3 as ref_1
              left join students as ref_2
              on (ref_1.student_id4 = ref_2.student_id )
            left join students3 as ref_3
            on (ref_3.ttt is NULL)
        where ref_3.student_id4 >
-- 1770743944
 VALUES
-- 864337200
(
            ref_3.xxxxxxxx)) as subq_0
    on (ref_0.ttt = subq_0.c1 )
where EXISTS (
  select  
      ref_0.student_id4 as c0, 
      ref_0.student_id4 as c1, 
      subq_0.c2 as c2, 
      case when ((subq_1.c3 <>
-- 1140524160
 ref_4.ttt) 
            and (EXISTS (
              select  
                  ref_0.student_id4 as c0, 
                  ref_0.student_id4 as c1, 
                  ref_0.ttt as c2, 
                  subq_1.c2 as c3, 
                  subq_1.c5 as c4, 
                  subq_1.c1 as c5, 
                  subq_0.c1 as c6, 
                  subq_0.c4 as c7, 
                  ref_4.student_id4 as c8, 
                  subq_0.c1 as c9, 
                  ref_0.student_id4 as c10, 
                  ref_4.ttt as c11, 
                  subq_1.c2 as c12, 
                  subq_1.c8 as c13
                from 
                  students3 as ref_7
                where (1=1)))) 
          and ((select ttt from students3)
               is not NULL) then ref_0.xxxxxxxx else ref_0.xxxxxxxx end
         as c3, 
      subq_0.c6 as c4, 
      subq_1.c3 as c5, 
      ref_4.ttt as c6, 
      ref_4.student_id4 as c7, 
      (select student_id3 from students)
         as c8, 
      (select student_id3 from students)
         as c9, 
      9 as c10, 
      ref_4.xxxxxxxx as c11, 
      ref_4.ttt as c12, 
      case when subq_0.c2 is not NULL then ref_0.ttt else ref_0.ttt end
         as c13, 
      ref_0.xxxxxxxx as c14
    from 
      students3 as ref_4
        inner join (select  
              ref_5.xxxxxxxx as c0, 
              ref_5.ttt as c1, 
              subq_0.c6 as c2, 
              subq_0.c3 as c3, 
              ref_5.ttt as c4, 
              ref_5.ttt as c5, 
              ref_6.xxxxxxxx as c6, 
              ref_5.xxxxxxxx as c7, 
              ref_0.xxxxxxxx as c8, 
              ref_6.student_id4 as c9, 
              ref_6.student_id4 as c10, 
              ref_5.student_id4 as c11
            from 
              students3 as ref_5
                right join students3 as ref_6
                on ((subq_0.c5 AND
-- 2090116239
 subq_0.c6) 
                    or (62 is NULL))
            where ref_0.ttt /
-- 1585070518
 ref_6.ttt) as subq_1
        on (ref_4.ttt = subq_1.c1 )
    where subq_0.c4 is not NULL)