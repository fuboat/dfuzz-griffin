WITH 
jennifer_0 AS (select  
    (select xxxxxxxx from students3)
       as c0, 
    ref_5.student_id3 as c1, 
    (select xxxxxxxx from students3)
       as c2, 
    ref_0.student_id3 as c3, 
    ref_0.student_id2 as c4, 
    ref_7.student_id as c5, 
    OCTET_LENGTH
-- 2057713583
(
      cast(case when ((1<>1)) 
          and ((1<>1)) then ref_2.student_id else ref_2.student_id end
         as INT)) as c6, 
    ref_5.student_id as c7, 
    ref_0.student_id as c8, 
    ref_3.student_id2 as c9
  from 
    students as ref_0
      inner join students3 as ref_1
        inner join students as ref_2
            inner join students as ref_3
              right join students3 as ref_4
                inner join students as ref_5
                on ((ref_4.xxxxxxxx LIKE
-- 382398533
 ref_5.student_id2) 
                    or ((EXISTS (
                        select  
                            ref_5.student_id as c0, 
                            ref_6.student_id3 as c1, 
                            ref_5.student_id as c2
                          from 
                            students as ref_6
                          where ref_5.student_id <=
-- 1159581739
 ref_6.student_id3)) 
                      or (ref_5.student_id3 is not NULL)))
              on (ref_3.student_id3 <
-- 560243803
 ref_5.student_id)
            on (ref_2.student_id2 = ref_5.student_id )
          left join students as ref_7
          on (ref_3.student_id ==
-- 155632710
 ref_2.student_id2)
        on ((1<>1))
      on (LOCATE
-- 1889566660
(
            cast(cast(null as TEXT) as TEXT),
            cast(ref_7.student_id as INT)) >
-- 518794461
 ref_2.student_id)
  where ref_0.student_id3 <>
-- 1531441588
 case when ((ref_1.xxxxxxxx LIKE
-- 382398533
 ref_7.student_id2) 
          and (ref_7.student_id is NULL)) 
        and (ref_2.student_id2 !=
-- 1827712593
 case when ref_2.student_id MOD
-- 1648197152
 ref_0.student_id3 then ref_2.student_id3 else ref_2.student_id3 end
            ) then ref_0.student_id else ref_0.student_id end
      ), 

jennifer_1 AS (select  
    LOCALTIME
-- 286657780
(
      cast(TRIM
-- 280952069
(
        cast(23 as INT)) as INT)) as c0, 
    subq_0.c8 as c1, 
    subq_0.c5 as c2
  from 
    (select  
          ref_8.xxxxxxxx as c0, 
          ref_8.xxxxxxxx as c1, 
          ref_8.xxxxxxxx as c2, 
          ref_8.xxxxxxxx as c3, 
          case when (6 <
-- 560243803
 89) 
              and (EXISTS (
                select  
                    ref_9.student_id2 as c0, 
                    ref_8.xxxxxxxx as c1
                  from 
                    students as ref_9
                  where ref_9.student_id LIKE
-- 1078339829
 ref_9.student_id)) then ref_8.xxxxxxxx else ref_8.xxxxxxxx end
             as c4, 
          (select xxxxxxxx from students3)
             as c5, 
          ref_8.xxxxxxxx as c6, 
          ref_8.xxxxxxxx as c7, 
          ref_8.xxxxxxxx as c8, 
          ref_8.xxxxxxxx as c9, 
          ref_8.xxxxxxxx as c10, 
          ref_8.xxxxxxxx as c11
        from 
          students3 as ref_8
        where REGEXP_REPLACE
-- 1070375927
(
            cast(ref_8.xxxxxxxx as TEXT),
            cast((select student_id from students)
               as INT)) =
-- 956292373
 26) as subq_0
  where case when subq_0.c7 is not NULL then subq_0.c4 else subq_0.c4 end
       is NULL)
select  
    subq_1.c14 as c0, 
    subq_1.c10 as c1, 
    subq_1.c0 as c2, 
    subq_1.c7 as c3, 
    subq_1.c8 as c4, 
    subq_1.c8 as c5
  from 
    (select  
          ref_11.c1 as c0, 
          ref_11.c1 as c1, 
          4 as c2, 
          ref_10.c2 as c3, 
          ref_11.c0 as c4, 
          ref_11.c2 as c5, 
          ref_11.c0 as c6, 
          ref_11.c0 as c7, 
          ref_11.c2 as c8, 
          REPLACE
-- 1044929758
(
            cast((select student_id from students)
               as INT),
            cast(cast(null as TEXT) as TEXT)) as c9, 
          ref_11.c0 as c10, 
          ref_11.c0 as c11, 
          ref_10.c1 as c12, 
          63 as c13, 
          90 as c14
        from 
          jennifer_1 as ref_10
            left join jennifer_1 as ref_11
            on (ref_10.c0 is NULL)
        where ref_11.c2 is NULL) as subq_1
  where subq_1.c2 =
-- 956292373
 subq_1.c14
